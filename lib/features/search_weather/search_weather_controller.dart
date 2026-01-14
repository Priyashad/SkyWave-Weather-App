import 'package:get/get.dart';

import '../../models/weather_model.dart';
import '../../services/api_service.dart';

class SearchWeatherController extends GetxController {
  var result = WeatherModel.empty().obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void searchCity(String city) async {
    if (city.isEmpty) {
      Get.snackbar(
        "Input Error",
        "Please enter a city name",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    try {
      isLoading.value = true;

      final data = await ApiService.getWeatherByCity(city);

      if (data != null) {
        result.value = data;
      } else {
        Get.snackbar(
          "Error",
          "City not found",
          snackPosition: SnackPosition.BOTTOM,
        );
      }
    } catch (e) {
      Get.snackbar(
        "API Error",
        "Failed to fetch weather",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }

  void clearSearch() {
    result.value = WeatherModel.empty();
  }
}
