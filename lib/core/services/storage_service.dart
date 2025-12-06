import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class StorageService extends GetxService {
  static Future saveUsername(String name) async {
    final box = GetStorage();
    await box.write('username', name);
  }

  static String? getUsername() {
    final box = GetStorage();
    return box.read('username');
  }

  static Future clearStorage() async {
    final box = GetStorage();
    await box.remove('username');
  }
}
