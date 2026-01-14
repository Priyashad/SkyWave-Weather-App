class WeatherModel {
  final String city;
  final double temp;
  final String desc;

  WeatherModel({
    required this.city,
    required this.temp,
    required this.desc,
  });

  factory WeatherModel.fromJson(Map<String, dynamic> json) {
    return WeatherModel(
      city: json["name"],
      temp: json["main"]["temp"].toDouble(),
      desc: json["weather"][0]["description"],
    );
  }

  factory WeatherModel.empty() => WeatherModel(
        city: "",
        temp: 0,
        desc: "",
      );
}