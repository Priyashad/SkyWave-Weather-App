import 'package:get/get.dart';

import '../search_weather/search_weather_binding.dart';
import '../search_weather/search_weather_view.dart';
import '../bottom_navbar/bottom_navbar_binding.dart';
import '../bottom_navbar/bottom_navbar_view.dart';
import '../favorites/favorites_binding.dart';
import '../favorites/favorites_view.dart';
import '../forecast/forecast_binding.dart';
import '../forecast/forecast_view.dart';
import '../home/home_binding.dart';
import '../home/home_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.BOTTOM_NAVBAR;

  static final routes = [
    GetPage(
      name: _Paths.BOTTOM_NAVBAR,
      page: () => const BottomNavbarView(),
      binding: BottomNavbarBinding(),
    ),
    GetPage(
      name: _Paths.HOME,
      page: () => HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.FAVORITES,
      page: () => FavoritesView(),
      binding: FavoritesBinding(),
    ),
    GetPage(
      name: _Paths.FORECAST,
      page: () => ForecastView(),
      binding: ForecastBinding(),
    ),
    GetPage(
      name: _Paths.SEARCH_WEATHER,
      page: () => SearchWeatherView(),
      binding: SearchWeatherBinding(),
    ),
  ];
}
