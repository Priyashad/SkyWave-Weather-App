import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:open_weather_map/features/favorites/favorites_view.dart';
import 'package:open_weather_map/features/forecast/forecast_view.dart';
import 'package:open_weather_map/features/home/home_view.dart';
import 'package:open_weather_map/features/search_weather/search_weather_view.dart';

import 'bottom_navbar_controller.dart';

class BottomNavbarView extends GetView<BottomNavbarController> {
  const BottomNavbarView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.pageIndex.value,
          children: [
            HomeView(),
            SearchWeatherView(),
            ForecastView(),
            FavoritesView(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          showUnselectedLabels: true,
          showSelectedLabels: true,
          onTap: controller.changePageIndex,
          currentIndex: controller.pageIndex.value,
          // backgroundColor: Colors.amber,
          unselectedItemColor: Colors.grey,
          selectedItemColor: Theme.of(context).colorScheme.primary,
          items: [
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.home, size: 20.0),
              ),
              label: 'Home',
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            ),
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.search, size: 20.0),
              ),
              label: 'Search',
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            ),
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.analytics, size: 20.0),
              ),
              label: 'Forecast',
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            ),
            BottomNavigationBarItem(
              icon: Container(
                margin: EdgeInsets.only(bottom: 7),
                child: Icon(Icons.favorite, size: 20.0),
              ),
              label: 'Favorites',
              backgroundColor: Theme.of(context).colorScheme.primaryContainer,
            ),
          ],
        ),
      ),
    );
  }
}
