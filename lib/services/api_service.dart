import 'package:dio/dio.dart';
import 'package:get/get.dart';

import '../models/forecast_model.dart';
import '../models/weather_model.dart';

const String API_KEY = "55eae902d45b1e753a980f3b44fa79c8";

class ApiService {
  static final Dio dio = Dio();

  static Future<WeatherModel?> getWeatherByLatLng(
    double lat,
    double lon,
  ) async {
    try {
      final response = await dio.get(
        "https://api.openweathermap.org/data/2.5/weather",
        queryParameters: {
          "lat": lat,
          "lon": lon,
          "appid": API_KEY,
          "units": "metric",
        },
      );

      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else {
        Get.snackbar(
          "Weather API Error",
          "${response.statusCode} - ${response.data['message'] ?? 'Unknown error'}",
          snackPosition: SnackPosition.BOTTOM,
        );
        return null;
      }
    } on DioException catch (e) {
      Get.snackbar(
        "Weather API Exception",
        "${e.response?.statusCode ?? e.message}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  }

  static Future<WeatherModel?> getWeatherByCity(String city) async {
    try {
      final response = await dio.get(
        "https://api.openweathermap.org/data/2.5/weather",
        queryParameters: {"q": city, "appid": API_KEY, "units": "metric"},
      );
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "City Not Found",
          "City '$city' not found",
          snackPosition: SnackPosition.BOTTOM,
        );
        return null;
      } else {
        Get.snackbar(
          "Weather API Error",
          "${response.statusCode} - ${response.data['message'] ?? 'Unknown error'}",
          snackPosition: SnackPosition.BOTTOM,
        );
        return null;
      }
    } on DioException catch (e) {
      Get.snackbar(
        "Weather API Exception",
        "${e.response?.statusCode ?? e.message}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return null;
    }
  }

  static Future<List<ForecastModel>> getForecastByCity(String city) async {
    try {
      final response = await dio.get(
        "https://api.openweathermap.org/data/2.5/forecast",
        queryParameters: {"q": city, "appid": API_KEY, "units": "metric"},
      );

      if (response.statusCode == 200) {
        return ForecastModel.fromList(response.data["list"]);
      } else if (response.statusCode == 404) {
        Get.snackbar(
          "City Not Found",
          "City '$city' not found",
          snackPosition: SnackPosition.BOTTOM,
        );
        return [];
      } else {
        Get.snackbar(
          "Forecast API Error",
          "${response.statusCode} - ${response.data['message'] ?? 'Unknown error'}",
          snackPosition: SnackPosition.BOTTOM,
        );
        return [];
      }
    } on DioException catch (e) {
      Get.snackbar(
        "Forecast API Exception",
        "${e.response?.statusCode ?? e.message}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return [];
    }
  }

  static Future<List<ForecastModel>> getForecastByLocation(
    double lat,
    double lon,
  ) async {
    try {
      final response = await dio.get(
        "https://api.openweathermap.org/data/2.5/forecast",
        queryParameters: {
          "lat": lat,
          "lon": lon,
          "appid": API_KEY,
          "units": "metric",
        },
      );

      if (response.statusCode == 200) {
        return ForecastModel.fromList(response.data["list"]);
      } else {
        Get.snackbar(
          "Forecast API Error",
          "${response.statusCode} - ${response.data['message'] ?? 'Unknown error'}",
          snackPosition: SnackPosition.BOTTOM,
        );
        return [];
      }
    } on DioException catch (e) {
      Get.snackbar(
        "Forecast API Exception",
        "${e.response?.statusCode ?? e.message}",
        snackPosition: SnackPosition.BOTTOM,
      );
      return [];
    }
  }
}
