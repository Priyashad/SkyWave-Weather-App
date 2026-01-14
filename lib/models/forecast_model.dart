import 'package:intl/intl.dart';

class ForecastModel {
  final double temp;
  final String time;
  final String description;
  final String icon;
  final DateTime dateTime;

  ForecastModel({
    required this.temp,
    required this.time,
    required this.description,
    required this.icon,
    required this.dateTime,
  });


  factory ForecastModel.fromJson(Map<String, dynamic> json) {
    final main = json['main'] ?? {};
    final weatherList = (json['weather'] as List?)!.cast<dynamic>();
    final weather0 = weatherList.isNotEmpty ? weatherList[0] as Map<String, dynamic> : <String, dynamic>{};

    double parsedTemp;
    try {
      parsedTemp = (main['temp'] ?? 0).toDouble();
    } catch (e) {
      parsedTemp = double.parse((main['temp'] ?? '0').toString());
    }

    final rawDtTxt = (json['dt_txt'] ?? '').toString();
    DateTime parsedDate;
    if (rawDtTxt.isNotEmpty) {
      parsedDate = DateTime.tryParse(rawDtTxt) ?? DateTime.fromMillisecondsSinceEpoch((json['dt'] ?? 0) * 1000);
    } else {
      parsedDate = DateTime.fromMillisecondsSinceEpoch((json['dt'] ?? 0) * 1000);
    }

    return ForecastModel(
      temp: parsedTemp,
      time: rawDtTxt,
      description: (weather0['description'] ?? '').toString(),
      icon: (weather0['icon'] ?? '').toString(),
      dateTime: parsedDate,
    );
  }

  static List<ForecastModel> fromList(List list) {
    return list.map((e) => ForecastModel.fromJson(e as Map<String, dynamic>)).toList();
  }

  String get formattedTime {
    try {
      return DateFormat('dd MMM, HH:mm').format(dateTime);
    } catch (e) {
      return time;
    }
  }

  String get dateOnly {
    try {
      return DateFormat('yyyy-MM-dd').format(dateTime);
    } catch (e) {
      return dateTime.toIso8601String();
    }
  }
}