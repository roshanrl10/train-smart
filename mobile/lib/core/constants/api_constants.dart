import 'package:flutter/foundation.dart';

class ApiConstants {
  static String get baseUrl {
    if (kIsWeb) {
      return 'http://localhost:3000/api';
    }
  // For Android Emulator, use 10.0.2.2. For real device, use your machine IP.
    return 'http://10.0.2.2:3000/api';
  }

  static String get serverUrl {
    if (kIsWeb) {
      return 'http://localhost:3000';
    }
    return 'http://10.0.2.2:3000';
  }
}
