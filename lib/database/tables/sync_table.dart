class SyncTable {
  static const String tableName = "sync_queue";
  static const String syncIdField = "id";
  static const String plantIdField = "plant_id";
  static const String actionField = "action";
  static const String statusField = "status";
  static const String timestampField = "timestamp";
  static const String payloadField = "payload";

  static const String createSql = '''
    CREATE TABLE $tableName(
      $syncIdField INTEGER PRIMARY KEY AUTOINCREMENT,
      $plantIdField TEXT NOT NULL,
      $actionField TEXT NOT NULL,
      $statusField TEXT NOT NULL,
      $timestampField TEXT NOT NULL,
      $payloadField TEXT
    )
  ''';
}
