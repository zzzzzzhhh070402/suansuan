class TimePeriod {
  final String name;
  final int index;
  final String range;
  final String earthlyBranch;

  const TimePeriod({
    required this.name,
    required this.index,
    required this.range,
    required this.earthlyBranch,
  });

  static const List<TimePeriod> all = [
    TimePeriod(name: '子时', index: 0, range: '23:00-01:00', earthlyBranch: '子'),
    TimePeriod(name: '丑时', index: 1, range: '01:00-03:00', earthlyBranch: '丑'),
    TimePeriod(name: '寅时', index: 2, range: '03:00-05:00', earthlyBranch: '寅'),
    TimePeriod(name: '卯时', index: 3, range: '05:00-07:00', earthlyBranch: '卯'),
    TimePeriod(name: '辰时', index: 4, range: '07:00-09:00', earthlyBranch: '辰'),
    TimePeriod(name: '巳时', index: 5, range: '09:00-11:00', earthlyBranch: '巳'),
    TimePeriod(name: '午时', index: 6, range: '11:00-13:00', earthlyBranch: '午'),
    TimePeriod(name: '未时', index: 7, range: '13:00-15:00', earthlyBranch: '未'),
    TimePeriod(name: '申时', index: 8, range: '15:00-17:00', earthlyBranch: '申'),
    TimePeriod(name: '酉时', index: 9, range: '17:00-19:00', earthlyBranch: '酉'),
    TimePeriod(name: '戌时', index: 10, range: '19:00-21:00', earthlyBranch: '戌'),
    TimePeriod(name: '亥时', index: 11, range: '21:00-23:00', earthlyBranch: '亥'),
  ];

  static TimePeriod fromHour(int hour) {
    final idx = (hour + 1) ~/ 2 % 12;
    return all[idx];
  }
}
