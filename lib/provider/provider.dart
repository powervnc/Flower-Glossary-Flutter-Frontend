// import 'dart:developer';

// import 'package:flutter/material.dart';
// import 'package:flutter_flowers_with_server/model/bloom_time.dart';
// import 'package:flutter_flowers_with_server/model/plant.dart';
// import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
// import 'package:flutter_flowers_with_server/model/plant_type.dart';
// import 'package:flutter_flowers_with_server/repository/flower_repository.dart';
// import 'package:flutter_flowers_with_server/repository/unified_repository.dart';
// import 'package:flutter_flowers_with_server/sockets/web_socket_service.dart';
// import 'package:uuid/uuid.dart';
// class PlantProvider with ChangeNotifier {
//   WebSocketService _service;
//   PlantProvider(this._service);

//   List<Plant> _plants = [];
//   bool _isLoading = false;

//   List<Plant> get plants => _plants;
//   bool get isLoading => _isLoading;



//   Future<void> deletePlant(String id) async {
//     try {
//       await this._service.deleteFlower(id);
//        _plants.removeWhere((plant) => plant.id == id);
//       notifyListeners();
//     } catch (e) {
//       throw Exception("Failed to delete plant: $e");
//     }
//   }

//   Future<void> addPlant(String name, String botanicalName, PlantType plantType,
//       BloomTime bloomTime, String meaning) async {
//     try {
      
//       final uuid = Uuid();
//       String randomId = uuid.v4();
//       Plant newPlant= Plant(id:randomId,name: name, botanicalName: botanicalName, plantType: plantType, bloomTime: bloomTime, meaning: meaning)
//       await this._service.insertFlower(newPlant);
//       this._plants.add(newPlant);
//       notifyListeners();
//     } catch (e) {
//       throw Exception("Failed to add a plant: $e");
//     }
//   }

//   Future<void> updatePlant(
//       String id,
//       String name,
//       String botanicalName,
//       PlantType plantType,
//       BloomTime bloomTime,
//       String meaning) async {
//     try {
    
//       Plant plant = Plant(
//         id: id,
//         name: name,
//         botanicalName: botanicalName,
//         plantType: plantType,
//         bloomTime: bloomTime,
//         meaning: meaning,
//       );


//       await this._service.updateFlower(plant);
//       final index = _plants.indexWhere((plant) => plant.id == id);
//       if (index != -1) {
//         _plants[index] = plant;
//         notifyListeners();
//       }
//     } catch (e) {
//       throw Exception("Failed to update plant: $e");
//     }
//   }


//   //TBD: only need it from the plants, now that i think . should delete the find by id from server but only after everything is ok
//   Future<Plant> findPlantById(String id) async {
//   try {
//     return _plants.firstWhere(
//       (plant) => plant.id == id,
//       orElse: () => Plant(
//         id: '-1',
//         name: '',
//         botanicalName: '',
//         plantType: PlantType.annuals,
//         bloomTime: BloomTime.spring,
//         meaning: '',
//       ),
//     );
//   } catch (e) {
//     throw Exception("Failed to find plant by id: $e");
//   }
// }
// }
