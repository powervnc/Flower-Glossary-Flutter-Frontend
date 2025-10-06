import 'dart:convert';
import 'package:flutter/cupertino.dart';
import 'package:flutter_flowers_with_server/model/plant.dart';
import 'package:flutter_flowers_with_server/model/plant_form_state.dart';
import 'package:flutter_flowers_with_server/widgets/inputs/myForm.dart';
import 'package:http/http.dart' as http;

class ServerFlowerRepository {
  final String baseUrl;

  ServerFlowerRepository(this.baseUrl);

  Future<List<Plant>> fetchFlowers() async {
    final response = await http.get(Uri.parse('$baseUrl/api/plants'));
    if (response.statusCode == 200) {
      final List<dynamic> data = jsonDecode(response.body);
      return data.map((json) => Plant.fromJson(json)).toList();
    } else {
      throw Exception('Failed to fetch plants. Status: ${response.statusCode}');
    }
  }

  Future<Plant> insertFlower(PlantFormState plant, String? sessionId) async {
    final response = await http.post(
      Uri.parse('$baseUrl/api/plants'),
      headers: {'Content-Type': 'application/json',  'session-id': sessionId ?? '' },
      body: jsonEncode(plant.toJson()),
    );
    print("resposnsse");
    print(response.statusCode);
    print(response);
    if (response.statusCode == 200) {
      return Plant.fromJson(jsonDecode(response.body));
    } else {
      debugPrint(
          "Failed to add flower.\nresponse.reasonPhrase = ${response.reasonPhrase}\nresponse.body = ${response.body}");
      throw Exception('Failed to add plant');
    }
  }

  Future<void> deleteFlower(String id, String? sessionId) async {
    final response = await http.delete(Uri.parse('$baseUrl/api/plants/$id'),
    headers: {'Content-Type': 'application/json',  'session-id': sessionId ?? '' },);
    if (response.statusCode != 200) {
       debugPrint(
          "Failed to delete flower.\nresponse.reasonPhrase = ${response.reasonPhrase}\nresponse.body = ${response.body}");
      throw Exception('Failed to delete plant');
    }
  }

  Future<void> updateFlower(Plant plant, String? sessionId) async {
    final response = await http.put(
      Uri.parse('$baseUrl/api/plants'),
      headers: {'Content-Type': 'application/json',  'session-id': sessionId ?? '' },
      body: jsonEncode(plant.toJson()),
    );

    if (response.statusCode != 200) {
       debugPrint(
          "Failed to update flower.\nresponse.reasonPhrase = ${response.reasonPhrase}\nresponse.body = ${response.body}");
      throw Exception('Failed to update plant');
    }
  }

  Future<Plant?> findById(String id) async {
    final response = await http.get(Uri.parse('$baseUrl/api/plants/$id'));
    if (response.statusCode == 200) {
      return Plant.fromJson(jsonDecode(response.body));
    } else if (response.statusCode == 404) {
      //no flower ( i did so =mething stupid and now i need not to have error when there is no flower in the server database)
      return null;
    } else {
      debugPrint(
          "Failed to search for flower by id.\nresponse.reasonPhrase = ${response.reasonPhrase}\nresponse.body = ${response.body}");
      throw Exception('Failed to to searcg for flower by id');
    }
  }

  

}
