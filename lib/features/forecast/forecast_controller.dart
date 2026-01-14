import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';

import '../../models/forecast_model.dart';
import '../../services/api_service.dart';

class ForecastController extends GetxController {

  TextEditingController cityCtrl = TextEditingController();
  var forecastList = <ForecastModel>[].obs;
  var loading = false.obs;
  var currentCity = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadDefaultForecast();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    super.onClose();
    cityCtrl.dispose();
  }

  Future<void> loadDefaultForecast() async {
    loading.value = true;

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final data = await ApiService.getForecastByLocation(
      position.latitude,
      position.longitude,
    );

    forecastList.value = data;
    currentCity.value = "Current Location";
    loading.value = false;
  }

  Future<void> searchForecast(String city) async {
    if (city.trim().isEmpty) return;

    loading.value = true;

    final data = await ApiService.getForecastByCity(city);
    forecastList.value = data;
    currentCity.value = city;

    loading.value = false;
  }

  void resetToDefault() {
    loadDefaultForecast();
  }
}
