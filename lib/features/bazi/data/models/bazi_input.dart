import 'gender.dart';

class BaziInput {
  final DateTime birthDate;
  final bool isLunar;
  final int birthHour;
  final String? timePeriod;
  final String? province;
  final String? city;
  final String? district;
  final Gender gender;
  final String? name;

  const BaziInput({
    required this.birthDate,
    this.isLunar = false,
    required this.birthHour,
    this.timePeriod,
    this.province,
    this.city,
    this.district,
    required this.gender,
    this.name,
  });

  Map<String, dynamic> toJson() => {
        'birthDate': birthDate.toIso8601String(),
        'isLunar': isLunar,
        'birthHour': birthHour,
        'timePeriod': timePeriod,
        'province': province,
        'city': city,
        'district': district,
        'gender': gender.name,
        'name': name,
      };
}
