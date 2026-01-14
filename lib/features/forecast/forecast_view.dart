import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'forecast_controller.dart';

class ForecastView extends GetView<ForecastController> {
  final ForecastController controller = Get.put(ForecastController());

  ForecastView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text("Forecast - ${controller.currentCity.value}")),centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.my_location),
            onPressed: controller.resetToDefault,
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller.cityCtrl,
                    decoration: InputDecoration(
                      hintText: "Search city forecast...",
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () => controller.searchForecast(
                    controller.cityCtrl.text.trim(),
                  ),
                ),
              ],
            ),
          ),

          Expanded(
            child: Obx(() {
              if (controller.loading.value) {
                return const Center(child: CircularProgressIndicator());
              }

              if (controller.forecastList.isEmpty) {
                return const Center(child: Text("No forecast data"));
              }

              return ListView.builder(
                itemCount: controller.forecastList.length,
                itemBuilder: (context, i) {
                  final item = controller.forecastList[i];

                  return Card(
                    color: Theme.of(context).colorScheme.primaryContainer,
                    margin: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    child: ListTile(
                      leading: item.icon.isNotEmpty
                          ? Image.network(
                              "https://openweathermap.org/img/wn/${item.icon}@2x.png",
                              width: 48,
                              height: 48,
                            )
                          : const Icon(Icons.cloud),
                      title: Text(item.formattedTime),
                      subtitle: Text(
                        "Temp: ${item.temp}°C - ${item.description}",
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }
}
