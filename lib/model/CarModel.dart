// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

class CarModel {
  final String vin;
  final String brend;
  final String model;
  final String color;
  final int distance;
  final int year;
  final bool isCrash;

  CarModel({
    required this.vin, 
    required this.brend, 
    required this.model, 
    required this.color, 
    required this.distance, 
    required this.year, 
    required this.isCrash});

  

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'vin': vin,
      'brend': brend,
      'model': model,
      'color': color,
      'distance': distance,
      'year': year,
      'isCrash': isCrash,
    };
  }

  factory CarModel.fromMap(Map<String, dynamic> map) {
    return CarModel(
      vin: map['vin'] as String,
      brend: map['brend'] as String,
      model: map['model'] as String,
      color: map['color'] as String,
      distance: map['distance'] as int,
      year: map['year'] as int,
      isCrash: _parseBool(map['isCrash']),
    );
  }
  static bool _parseBool(dynamic value) {
    if (value == null) return false; // или бросайте исключение
    if (value is bool) return value;
    if (value is int) return value != 0;
    if (value is String) {
      return value.toLowerCase() == 'true' || 
             value == '1' || 
             value.toLowerCase() == 'yes';
    }
    return false; // Значение по умолчанию
  }

  String toJson() => json.encode(toMap());

  factory CarModel.fromJson(String source) => CarModel.fromMap(json.decode(source) as Map<String, dynamic>);
}
