import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static Future<void> load() async {
    await dotenv.load(fileName: '.env');
  }

  static String? get(String key) {
    return dotenv.env[key];
  }

  static String getRequired(String key) {
    final value = dotenv.env[key];
    if (value == null) {
      throw Exception('Environment variable $key is required but not found');
    }
    return value;
  }
}
