import 'bloom_time.dart';
import 'plant_type.dart';

class Plant {
  final String id;
  final String name;
  final String botanicalName;
  final PlantType plantType;
  final BloomTime bloomTime;
  final String meaning;

  Plant({
    required this.id,
    required this.name,
    required this.botanicalName,
    required this.plantType,
    required this.bloomTime,
    required this.meaning,
  });

  Plant.copy(Plant other)
      : id =other.id,
        name = other.name,
        botanicalName = other.botanicalName,
        meaning = other.meaning,
        plantType = other.plantType,
        bloomTime = other.bloomTime;

  factory Plant.fromJson(Map<String, dynamic> json) {
    return Plant(
      id: json['id'] as String,
      name: json['name'] as String,
      botanicalName: json['botanicalName'] as String,
      plantType: PlantTypeExtension.fromString(json['plantType'] as String),
      bloomTime: BloomTimeExtension.fromString(json['bloomTime'] as String),
      meaning: json['meaning'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'botanicalName': botanicalName,
      'plantType': plantType.toJson(),
      'bloomTime': bloomTime.toJson(),
      'meaning': meaning,
    };
  }
}
