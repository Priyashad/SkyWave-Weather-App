import 'package:get_storage/get_storage.dart';

class LocalStorage {
  static final box = GetStorage();

  static List<String> getFavorites() {
    return List<String>.from(box.read("favorites") ?? []);
  }

  static void saveFavorites(List<String> list) {
    box.write("favorites", list);
  }
}