enum PlantType { annuals, perennials, biennials }

extension PlantTypeExtension on PlantType {
  static PlantType fromString(String plantType) {
    switch (plantType.toLowerCase()) {
      case 'annuals':
        return PlantType.annuals;
      case 'perennials':
        return PlantType.perennials;
      case 'biennials':
        return PlantType.biennials;
      default:
        throw ArgumentError('Unknown PlantType: $plantType');
    }
  }

  String toJson() {
    return toString().split('.').last.toLowerCase();
  }
  String asString(){
    return toJson();
  }


}
