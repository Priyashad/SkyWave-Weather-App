import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../favorites/favorites_controller.dart';
import 'search_weather_controller.dart';

class SearchWeatherView extends GetView<SearchWeatherController> {
  final SearchWeatherController controller = Get.put(SearchWeatherController());
  final FavoritesController favController = Get.put(FavoritesController());
  final TextEditingController cityCtrl = TextEditingController();

  SearchWeatherView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Search City Weather"),centerTitle: true,),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextField(
              controller: cityCtrl,
              decoration: InputDecoration(
                hintText: "Enter city name",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                child: const Text("Search Weather"),
                onPressed: () {
                  controller.searchCity(cityCtrl.text);
                },
              ),
            ),

            const SizedBox(height: 10),

            Obx(() {
              if (controller.isLoading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.result.value.city.isEmpty) {
                return const SizedBox();
              }

              final city = controller.result.value.city;
              final isFav = favController.isFavorite(city);

              return Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 6,
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(8),
                  child: Column(
                    children: [
                      Text(
                        city,
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "${controller.result.value.temp}°C",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        controller.result.value.desc,
                        style: const TextStyle(fontSize: 16),
                      ),

                      const SizedBox(height: 10),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: isFav
                              ? null
                              : () {
                                  favController.addFavorite(city);
                                  controller.clearSearch();
                                  cityCtrl.clear();
                                },
                          icon: const Icon(Icons.favorite),
                          label: Text(
                            isFav ? "Already in Favorites" : "Add to Favorites",
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 10),

            Obx(() {
              if (favController.favorites.isEmpty) {
                return const SizedBox();
              }

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Favorite Cities",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: favController.favorites.length,
                    itemBuilder: (context, index) {
                      final city = favController.favorites[index];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 5.0),
                        child: Card(
                          child: ListTile(
                            title: Text(city),
                            trailing: const Icon(
                              Icons.favorite,
                              color: Colors.red,
                            ),
                            onTap: () {
                              cityCtrl.text = city;
                              controller.searchCity(city);
                            },
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}
