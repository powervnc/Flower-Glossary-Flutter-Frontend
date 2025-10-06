
import 'dart:convert';

import 'package:flutter_flowers_with_server/database/app_database.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/myForm.dart';
import 'package:sqflite/sqflite.dart';

class SyncService {

  SyncService();

  Future<void> handleDeleteConflict(String plantId) async {
    final Database _db = await FlowerDatabase.instance.database;
    final existingOperations = await _db.query(
      'sync_queue',
      where: 'plant_id = ?',
      whereArgs: [plantId],
    );  
    if (existingOperations.any((op) => op['action'] == 'CREATE')) {
      await removeFromSyncQueue(plantId);
    } else {
      await _db.insert(
        'sync_queue',
        {
          'plant_id': plantId,
          'action': 'DELETE',
          'status': 'pending',
          'timestamp': DateTime.now().toIso8601String(),
          'payload':''
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }


  Future<void> handleUpdateConflict(String plantId, Plant payload) async {
    final Database _db = await FlowerDatabase.instance.database;
    final existingOperations = await _db.query(
      'sync_queue',
      where: 'plant_id = ?',
      whereArgs: [plantId],
    );
    print("existing operations:::");
    print(existingOperations);
    if (existingOperations.any((op) => op['action'] == 'CREATE')) {
      await removeFromSyncQueue(plantId);
      await _db.insert(
        'sync_queue',
        {
          'plant_id': plantId,
          'action': 'CREATE',
          'status': 'pending',
          'timestamp': DateTime.now().toIso8601String(),
          'payload': jsonEncode(payload.toJson())
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    } else {
    
      await _db.insert(
        'sync_queue',
        {
          'plant_id': plantId,
          'action': 'UPDATE',
          'status': 'pending',
          'timestamp': DateTime.now().toIso8601String(),
          'payload': jsonEncode(payload.toJson())
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }
  }



  Future<void> addCreateOperationsSyncQueue(String plantId ,PlantFormState payload) async {
    final Database _db = await FlowerDatabase.instance.database;
      await _db.insert(
        'sync_queue',
        {
          'plant_id': plantId,
          'action': 'CREATE',
          'status': 'pending',
          'timestamp': DateTime.now().toIso8601String(),
          'payload' : jsonEncode(payload.toJson()),
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
  }

  Future<void> removeFromSyncQueue(String plantId) async {
    final Database _db = await FlowerDatabase.instance.database;
    await _db.delete(
      'sync_queue',
      where: 'plant_id = ?',
      whereArgs: [plantId],
    );
  }

  Future<List<Map<String, dynamic>>> fetchPendingOperations() async {
    final Database _db = await FlowerDatabase.instance.database;
    return await _db.query(
      'sync_queue',
      where: 'status = ?',
      whereArgs: ['pending'],
    );
  }


  Future<void> markOperationAsCompleted(String plantId, String action) async {
    final Database _db = await FlowerDatabase.instance.database;
    await _db.update(
      'sync_queue',
      {'status': 'completed'},
      where: 'plant_id = ? AND action = ?',
      whereArgs: [plantId, action],
    );
  }
}
