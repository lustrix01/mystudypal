import 'package:hive_flutter/hive_flutter.dart';

class StorageService {
  static Future init() async {
    await Hive.initFlutter();

    await Hive.openBox("notes");
    await Hive.openBox("todos");
    await Hive.openBox("pdfs");
  }
}
