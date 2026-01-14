import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../storage/local_storage.dart';

class FavoritesController extends GetxController {
  
  final GetStorage box = GetStorage();
  var favorites = <String>[].obs;

  @override
  void onInit() {
    super.onInit();
    loadFavorites();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void loadFavorites() {
    List? stored = box.read('favorites');
    if (stored != null) {
      favorites.value = List<String>.from(stored);
    }
  }

  void addFavorite(String city) {
    if (!favorites.contains(city)) {
      favorites.add(city);
      box.write('favorites', favorites.toList());
    }
  }

  bool isFavorite(String city) {
    return favorites.contains(city);
  }

  void removeFavorite(String city) {
    favorites.remove(city);
    box.write('favorites', favorites.toList());
  }
}
