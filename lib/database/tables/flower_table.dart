class FlowerTable {
  static const String tableName = "flower_table";
  static const String flowerIdField = "id";
  static const String flowerNameField = "flower_name";
  static const String botanicalNameField = "botanical_name";
  static const String plantTypeField = "plant_type";
  static const String bloomTimeField = "bloom_time";
  static const String meaningField = "meaning";

  static const String createSql = '''
    CREATE TABLE $tableName(
      $flowerIdField TEXT PRIMARY KEY,
      $flowerNameField TEXT NOT NULL,
      $botanicalNameField TEXT NOT NULL,
      $plantTypeField TEXT NOT NULL,
      $bloomTimeField TEXT NOT NULL,
      $meaningField TEXT NOT NULL
    )
  ''';
}
