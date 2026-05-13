import 'package:hive_flutter/hive_flutter.dart';
import '../../data/models/book_model_hive.dart';

class HiveConfig {
  static const String bookBoxName = 'books';

  static Future<void> init() async {
    await Hive.initFlutter();
    
    // Register adapter
    if (!Hive.isAdapterRegistered(0)) {
      Hive.registerAdapter(BookModelHiveAdapter());
    }
  }

  static Future<Box<BookModelHive>> openBookBox() async {
    return await Hive.openBox<BookModelHive>(bookBoxName);
  }

  static Future<void> closeAllBoxes() async {
    await Hive.close();
  }
}
