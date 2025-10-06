import './plant_type.dart';
import './bloom_time.dart';

class PlantFormState {
  String name;
  String botanicalName;
  PlantType plantType;
  BloomTime bloomTime;
  String meaning;

  PlantFormState({
    required this.name,
    required this.botanicalName,
    required this.plantType,
    required this.bloomTime,
    required this.meaning,
  });
  factory PlantFormState.fromJson(Map<String, dynamic> json) {
    return PlantFormState(
      name: json['name'] as String,
      botanicalName: json['botanicalName'] as String,
      plantType: PlantTypeExtension.fromString(json['plantType'] as String),
      bloomTime: BloomTimeExtension.fromString(json['bloomTime'] as String),
      meaning: json['meaning'] as String,
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'botanicalName': botanicalName,
      'plantType': plantType.toJson(),
      'bloomTime': bloomTime.toJson(),
      'meaning': meaning,
    };
  }
}

extension PlantFormStateCopyWith on PlantFormState {
  PlantFormState copyWith({
    String? name,
    String? botanicalName,
    PlantType? plantType,
    BloomTime? bloomTime,
    String? meaning,
  }) {
    return PlantFormState(
      name: name ?? this.name,
      botanicalName: botanicalName ?? this.botanicalName,
      plantType: plantType ?? this.plantType,
      bloomTime: bloomTime ?? this.bloomTime,
      meaning: meaning ?? this.meaning,
    );
  }
}

extension PlantFormStateString on PlantFormState {
  String stateToString() {
    return "Plant state:\nName=$name\nBotanical Name=$botanicalName\nPlant Type=${plantType.toString().split('.').last}\nBloom Time=${bloomTime.toString().split('.').last}\nMeaning=$meaning";
  }
}


