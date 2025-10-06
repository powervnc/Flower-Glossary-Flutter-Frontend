import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
import 'package:flutter_flowers_with_server/repository/flower_repository.dart';
import 'package:flutter_flowers_with_server/repository/flower_repository_connected_server.dart';
import 'package:flutter_flowers_with_server/repository/syncService.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/myForm.dart';
import 'package:logger/logger.dart';
import 'package:uuid/uuid.dart';
import 'package:web_socket_channel/io.dart';
import 'package:web_socket_channel/status.dart' as status;

class WebSocketService with ChangeNotifier {
  static WebSocketService? _instance;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  late IOWebSocketChannel _client;
  bool _isConnected = false;

  List<Plant> _plants = [];
  get plants => _plants;
  final _sendBuffer = Queue<Map<String, dynamic>>();

  Timer? heartBeatTimer, _reconnectTimer;
  final _heartbeatInterval = 10;
  final _reconnectInterval = 5;
  int _reconnectCount = 120;

  var logger = Logger();
  late LocalFlowerRepository localRepository = LocalFlowerRepository();
  late ServerFlowerRepository serverRepository = ServerFlowerRepository("http://10.0.2.2:8080");
  SyncService syncRepo = SyncService();
  bool get isConnected => _isConnected;
  String? _sessionId = "";
  String? get sessionId => _sessionId;
  Future<void> initialize() async {
    _plants = await localRepository.fetchFlowers();  
    logger.v("[SERVER][INIT] Loaded ${_plants.length} plants from local storage.");
    notifyListeners();
    connectToSocket();
  }
  Future<void> connectToSocket() async {
    if (_isConnected) return;

    logger.v("[SERVER] Trying to connect to WebSocket");
    try {
      WebSocket.connect(
        Uri(scheme: "ws", host: "10.0.2.2", port: 8080, path: "ws/plants").toString(),
      ).timeout(const Duration(seconds: 15)).then((ws) async {
        print("hereee");
        _client = IOWebSocketChannel(ws);
        _isConnected = true;
        notifyListeners();
        _reconnectCount = 120;
        logger.v("[SERVER] Connected to WebSocket");
        _listenToMessages();
        _startHeartBeatTimer();
        await resyncWithServer();
      }).catchError((error) {
        logger.e("[SERVER][ERROR] WebSocket connection failed: $error");
        _isConnected=false;
        notifyListeners();
        _reconnect();
      });
    } catch (e) {
      logger.e("[SERVER][ERROR] Error in WebSocket connection: $e");
      _isConnected=false;
      notifyListeners();
      _reconnect();
    }
  }

  void _reconnect() {
    if (!_isConnected && (_reconnectTimer == null || !_reconnectTimer!.isActive) && _reconnectCount > 0) {
      _reconnectTimer = Timer.periodic(Duration(seconds: _reconnectInterval), (timer) {
        connectToSocket();
        _reconnectCount--;
      });
    }
  }

  void _listenToMessages() {
    _client.sink.add(json.encode({"message": "/app/connect"}));
    _client.stream.listen((message) async {
      _setLoading(true);
      notifyListeners();
      try {
        var msg = jsonDecode(message);
        if (msg is String) { 
         _sessionId = msg;
         return;
       
      }
        if (msg['senderSessionId'] == _sessionId) {
          logger.v("[SERVER] Ignoring message from self.");
          return; 
        }
        switch (msg['type']) {
          case "CREATE":
            logger.v("[SERVER] Plant created: ${msg['data']}");
            await localRepository.insertFlower(Plant.fromJson(msg['data']));
            _plants.add(Plant.fromJson(msg['data']));
            break;
          case "UPDATE":
            logger.v("[SERVER] Plant updated: ${msg['data']}");
            final updatedPlant = Plant.fromJson(msg['data']);
            final index = _plants.indexWhere((p) => p.id == updatedPlant.id);
            if (index != -1){ 
              await localRepository.updateFlower(updatedPlant);
              _plants[index] = updatedPlant;
              
            }
            break;
          case "DELETE":
            logger.v("[SERVER] Plant deleted: ${msg['data']}");
            await localRepository.deleteFlower(msg['data']);
            _plants.removeWhere((plant) => plant.id == msg['data']);
            break;
        }
      
      } catch (e) {
        logger.e("[SERVER][ERROR] Failed to process message: $e");
      } finally {
        _setLoading(false);
      }
    }, onDone: () {
      _isConnected = false;
      notifyListeners();
      _reconnect();
    });
  }

  
//   Future<void> resyncWithServer()async {
//   if (!_isConnected) return; 

//   /// explananation : trying to do all the operations from the buffer 
//   /// btw: i coded such so that the only way i should have an error is if the server is not coonected to
//   /// for deletes i didnt throw an error if could not find the item on the server side ( what if 2 app users the same operation) TBD: error only if the serve is no conected
//   //even so: the operations are not forgotten, they are put back to the buffer if there is an error
//   _setLoading(true);
//   logger.v("[SERVER][RESYNC] Starting resync operation.");
//   while (_sendBuffer.isNotEmpty) {
//     var operation = _sendBuffer.removeFirst();
//     try {
//       logger.v("[SERVER][RESYNC] Processing operation: $operation");
//       await pushToServer(operation);
//     } catch (e) {
//       logger.e("[SERVER][RESYNC] Failed to process operation: $e");
//       _sendBuffer.addFirst(operation); 
//       break; 
//     }
//   }

//   try {
//     logger.v("[SERVER][RESYNC] Fetching latest data from server.");
//     List<Plant> serverPlants = await serverRepository.fetchFlowers();
//     await localRepository.deleteAllFlowers(); 
//     for (var plant in serverPlants) {
//       await localRepository.insertFlower(plant);
//     }
//     this._plants = serverPlants;
//     logger.v("[SERVER][RESYNC] Resync completed successfully.");
//   } catch (e) {
//     logger.e("[SERVER][RESYNC] Failed to fetch or update data: $e");
//   }
//   _setLoading(false);

// }


  Future<void> resyncWithServer() async {
    if (!_isConnected) return;

    _setLoading(true);
    notifyListeners();
    logger.v("[SERVER][RESYNC] Starting resync operation.");

    try {
      List<Map<String, dynamic>> pendingOperations =
          await syncRepo.fetchPendingOperations();
      for (var operation in pendingOperations) {
        try {
          logger.v("[SERVER][RESYNC] Processing operation: $operation");
          await pushToServer(operation);
          await syncRepo.markOperationAsCompleted(
              operation['plant_id'], operation['action']);
        } catch (e) {
          logger.e("[SERVER][RESYNC] Failed to process operation: $e");
          break; 
        }
      }

      logger.v("[SERVER][RESYNC] Fetching latest data from server.");
      List<Plant> serverPlants = await serverRepository.fetchFlowers();
      await localRepository.deleteAllFlowers();
      for(var plant in serverPlants){
        await localRepository.insertFlower(plant);
      }
      this._plants = await localRepository.fetchFlowers();
      logger.v("[SERVER][RESYNC] Resync completed successfully.");
    } catch (e) {
      logger.e("[SERVER][RESYNC] Failed to resync: $e");
    } finally {
      _setLoading(false);
      notifyListeners();
    }
  }

  Future<void> pushToServer(Map<String, dynamic> operation) async {
    if (_isConnected) {
      logger.v("[SERVER][Sending] $operation");
      try {
        switch (operation['action']) {
          case 'CREATE':
            await serverRepository.insertFlower(
                PlantFormState.fromJson(jsonDecode(operation['payload'])), _sessionId);
            break;
          case 'UPDATE':
            await serverRepository.updateFlower(
                Plant.fromJson(jsonDecode(operation['payload'])), _sessionId);
            break;
          case 'DELETE':
            await serverRepository.deleteFlower(
                operation['plant_id'], _sessionId);
            break;
        }
      } catch (e) {
        logger.e("[SERVER][ERROR] Failed to send operation to server: $e");
        rethrow; 
      }
    } else {
      logger.v("[SERVER][Pushing to queue] $operation");
      try{
      await syncRepo.addCreateOperationsSyncQueue(
          operation['plantId'], operation['payload']);
      }catch(e){
        logger.e("[DATABASE][ERROR] Failed to add the operation: $e");
      }
    }
  }


  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }
  _startHeartBeatTimer() {
    heartBeatTimer =
        Timer.periodic(Duration(seconds: _heartbeatInterval), (Timer timer) {
          logger.v("[SERVER][Sending] HEARTBEAT");
          _client.sink?.add(json.encode({
            "type": "HEARTBEAT", "data": "HeartBeat"
          }));
        });
  }
  //  Future<void> pushToServer(Map<String, dynamic> operation) async {
  //   if (_isConnected) {
  //     logger.v("[SERVER][Sending] $operation");
  //     if(operation['type']=='CREATE'){
  //       await serverRepository.insertFlower(operation['data'],_sessionId);

  //     }
  //     else if (operation['type']=='UPDATE'){
  //       await serverRepository.updateFlower(operation['data'],_sessionId);

  //     }
  //     else if (operation['type']=='DELETE'){
  //       await serverRepository.deleteFlower(operation['data'],_sessionId);
  //     }
      
  //     logger.v("[SERVER][Sent] $operation");
  //   } else {
  //     logger.v("[SERVER][Pushing to buffer] $operation");
  //     _sendBuffer.add(operation);
  //   }
  // }

  Future<bool> deleteFlower(String id) async{
    bool isFlowerDeletedByServer = false;
    if( isConnected){
      try{
        await serverRepository.deleteFlower(id,_sessionId);
        isFlowerDeletedByServer = true;
      }
      catch(e){
         print('Server delete failed:$e\n');
        
      }
    }
      await localRepository.deleteFlower(id);
      _plants.removeWhere((plant) => plant.id == id);
      notifyListeners();
      if(!isFlowerDeletedByServer) {
      //   _sendBuffer.add({
      //   'type':'DELETE',
      //   'data':id
      // });
        await syncRepo.handleDeleteConflict(id);
      }
      return isFlowerDeletedByServer;
  

  }

    //we provide a uniquely generated id before we try to add the flower to the server
  //server succes: we get the plant data with an id generated by the server and we also insert it in the local DB
  //sever failure: we insert the plant with the uniquely generated id in the localDB
  //why? : because this way, when we are offline and we created the flower ther, we can update, delete the flower
  Future<bool> insertFlower(PlantFormState plantForm) async{
    const uuid = Uuid();
    String uniqueId = uuid.v4(); 
    Plant plant= Plant(id: uniqueId, name: plantForm.name, botanicalName: plantForm.botanicalName, plantType: plantForm.plantType, bloomTime: plantForm.bloomTime, meaning: plantForm.meaning);
    bool isFlowerAddedToServer = false;
    if(isConnected){
      try{
         print("API ADD flower - START flower = $plantForm");
         plant = await serverRepository.insertFlower(plantForm,_sessionId);
         print("API ADD book - SUCCESS flower = $plant");
         isFlowerAddedToServer = true;
      }catch(e){
        print('Server add failed. $e\n Relying on the local DB to add the flower!\n');
      }
    }
      print("DB ADD flower - START flower = $plant");
      await localRepository.insertFlower(plant);
      print("DB ADD flower - SUCCESS");
       _plants.add(plant);
      notifyListeners();
      if(!isFlowerAddedToServer) {
       await syncRepo.addCreateOperationsSyncQueue(plant.id, plantForm);
      }
      return isFlowerAddedToServer;
    }


    Future<bool> updateFlower(Plant plant) async{
    bool isFlowerUpdatedToServer = false;
    if(isConnected){
      try{
         print("API UPDATE flower - START flower = $plant");
         await serverRepository.updateFlower(plant, _sessionId);
         print("API UPDATE book - SUCCESS book = $plant");
         isFlowerUpdatedToServer = true;
      }catch(e){
        print('Server add failed. $e\n Relying on the local DB to add the flower!\n');      
      }
    }
       print("DB UPDATE flower - START flower = $plant");
       await localRepository.updateFlower(plant);
       print("DB UPDATE flower - SUCCESS");
       final index = _plants.indexWhere((p) => p.id == plant.id);
       if (index != -1) {
        _plants[index] = plant;
      }
       notifyListeners();
       if(!isFlowerUpdatedToServer) {
      //   _sendBuffer.add({
      //   'type':'UPDATE',
      //   'data': plant
      // });
        await syncRepo.handleUpdateConflict(plant.id, plant);
       }
       return isFlowerUpdatedToServer;
  }

  Future<Plant?> findById(String id)async{
    Plant? plant;
    plant= await localRepository.findById(id);
    print("find plant by id result: ${plant!.id}" );
    return plant;
  }

   
}



