import '../model/plant.dart';

class PlantValidator {
  static const int maxNameLength = 30;
  static const int maxBiologicalNameLength = 50;
  static final RegExp namePattern = RegExp(r'^[A-Za-z]+( [A-Za-z]+)*$');

  static List<String> validate(Plant plant) {
    final List<String> errors = [];

    String? nameError = validateName(plant.name);
    if (nameError != null) errors.add(nameError);

    String? botanicalNameError = validateBotanicalName(plant.botanicalName);
    if (botanicalNameError != null) errors.add(botanicalNameError);

    String? meaningError = validateMeaning(plant.meaning);
    if (meaningError != null) errors.add(meaningError);

    String? plantTypeError = validateName(plant.plantType.toString());
    if (plantTypeError != null) errors.add(plantTypeError);

    String? bloomTimeError = validateBloomTime(plant.bloomTime.toString());
    if (bloomTimeError != null) errors.add(bloomTimeError);

    return errors;
  }


  static String? validateName(String? name) {
    if (name == null) return "Name cannot be empty.";
    if (name.isEmpty) {
      return "Name is required.";
    }
    if (!namePattern.hasMatch(name)) {
      return "Name can only contain letters and a single space between words.";
    }
    if (name.length > maxNameLength) {
      return "Name cannot be longer than $maxNameLength characters.";
    }
    return null;
  }

  static String? validateBotanicalName(String? botanicalName) {
     if (botanicalName == null) return "Botanical name cannot be empty.";
    if (botanicalName.isEmpty) {
      return "Botanical name is required.";
    }
    if (!namePattern.hasMatch(botanicalName)) {
      return "Botanical name can only contain letters and a single space between words.";
    }
    if (botanicalName.length > maxBiologicalNameLength) {
      return "Botanical name cannot be longer than $maxBiologicalNameLength characters.";
    }
    return null;
  }

  static String? validateMeaning(String? meaning) {
    if (meaning == null) return "Meaning cannot be empty.";
    if (meaning.isEmpty) {
      return "Meaning is required.";
    }
    return null;
  }

  static String? validatePlantType(String plantType) {
    if (plantType.isEmpty) {
      return "Plant type is required.";
    }
    return null;
  }

  static String? validateBloomTime(String bloomTime) {
    if (bloomTime.isEmpty) {
      return "Bloom time is required.";
    }
    return null;
  }
}
