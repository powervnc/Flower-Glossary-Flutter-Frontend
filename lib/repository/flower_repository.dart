import 'package:flutter_flowers_with_server/model/bloom_time.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_type.dart';

import 'package:sqflite/sqflite.dart';

import '../database/app_database.dart';

class LocalFlowerRepository {
  Future<List<Plant>> fetchFlowers() async {
    try {
      Database database = await FlowerDatabase.instance.database;
      final List<Map<String, dynamic>> maps = await database.query('flower_table');
      print("mapL");
      print(maps);
      return List<Plant>.generate(maps.length, (index) {
        return Plant(
          id: maps[index]["id"],
          name: maps[index]["flower_name"],
          botanicalName: maps[index]["botanical_name"],
          plantType: PlantTypeExtension.fromString(maps[index]["plant_type"]),
          bloomTime: BloomTimeExtension.fromString(maps[index]["bloom_time"]),
          meaning: maps[index]["meaning"],
        );
      });
    } catch (e) {
      throw Exception("Failed to fetch flowers: $e");
    }
  }


  Future<void> deleteAllFlowers() async {
    try{
      Database database = await FlowerDatabase.instance.database;
      await database.delete('flower_table');

    }catch(e){
     throw Exception("Failed to delete all flowers: $e"); 
    }

  }

  Future<void> insertFlower(Plant flower) async {
    try {
      Database database = await FlowerDatabase.instance.database;

      await database.insert(
        "flower_table",
        {
          "id": flower.id,
          "flower_name": flower.name,
          "botanical_name": flower.botanicalName,
          "plant_type": flower.plantType.toJson(),
          "bloom_time": flower.bloomTime.toJson(),
          "meaning": flower.meaning,
        },
        conflictAlgorithm: ConflictAlgorithm.ignore
      );
    } catch (e) {
      throw Exception("Failed to insert flower: $e");
    }
  }

  Future<void> deleteFlower(String id) async {
    try {
      Database database = await FlowerDatabase.instance.database;

      await database.delete(
        "flower_table",
        where: "id = ?",
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception("Failed to delete flower: $e");
    }
  }

  Future<void> updateFlower(Plant flower) async {
    try {
      Database database = await FlowerDatabase.instance.database;

      await database.update(
        "flower_table",
        {
          "id": flower.id,
          "flower_name": flower.name,
          "botanical_name": flower.botanicalName,
          "plant_type": flower.plantType.toJson(),
          "bloom_time": flower.bloomTime.toJson(),
          "meaning": flower.meaning,
        },
        where: "id = ?",
        whereArgs: [flower.id],
      );
    } catch (e) {
      throw Exception("Failed to update flower: $e");
    }
  }

  Future<Plant?> findById(String id) async {
    try {
      Database database = await FlowerDatabase.instance.database;
      final List<Map<String, dynamic>> maps = await database.query(
        "flower_table",
        where: "id = ?",
        whereArgs: [id],
      );
      if (maps.isEmpty) {
        return null;
      }
      return Plant(
        id: maps[0]["id"],
        name: maps[0]["flower_name"],
        botanicalName: maps[0]["botanical_name"],
        plantType: PlantTypeExtension.fromString(maps[0]["plant_type"]),
        bloomTime: BloomTimeExtension.fromString(maps[0]["bloom_time"]),
        meaning: maps[0]["meaning"],
      );
    } catch (e) {
      throw Exception("Failed to find flower by id: $e");
    }
  }
 

}
