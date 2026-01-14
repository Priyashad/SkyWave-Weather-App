import 'dart:async';

import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../../models/forecast_model.dart';
import '../../models/weather_model.dart';
import '../../services/api_service.dart';

class HomeController extends GetxController {
  var currentDate = ''.obs;
  var currentTime = ''.obs;
  var isLoading = false.obs;
  var weather = WeatherModel.empty().obs;
  var lat = 0.0.obs;
  var lon = 0.0.obs;
  var forecast = <ForecastModel>[].obs;

  @override
  void onInit() {
    super.onInit();
    startDateTime();
    getCurrentLocationWeather();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
  }

  void startDateTime() {
    Timer.periodic(const Duration(seconds: 1), (_) {
      DateTime now = DateTime.now();
      currentDate.value = DateFormat('EEEE dd\'th\' MMMM yyyy').format(now);
      currentTime.value = DateFormat('HH:mm:ss').format(now);
    });
  }

  Future<void> getCurrentLocationWeather() async {
    isLoading.value = true;

    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
      lat.value = position.latitude;
      lon.value = position.longitude;

      final result = await ApiService.getWeatherByLatLng(lat.value, lon.value);
      if (result != null) {
        weather.value = result;
      }

      forecast.value = await ApiService.getForecastByLocation(
      position.latitude,
      position.longitude,
    );

    } catch (e) {
      Get.snackbar(
        "Location Error",
        "Could not get location",
        snackPosition: SnackPosition.BOTTOM,
      );
    }

    isLoading.value = false;
  }
}
