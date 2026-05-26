import 'package:intl/intl.dart';

extension DateTimeFormatting on DateTime {
  String get formatted => DateFormat('yyyy-MM-dd HH:mm').format(this);
  String get dateOnly => DateFormat('yyyy-MM-dd').format(this);
  String get chineseDate {
    final days = [
      '初一','初二','初三','初四','初五','初六','初七','初八','初九','初十',
      '十一','十二','十三','十四','十五','十六','十七','十八','十九','二十',
      '廿一','廿二','廿三','廿四','廿五','廿六','廿七','廿八','廿九','三十',
    ];
    return '${year}年${month}月${day}日';
  }

  String get chineseZodiac {
    const animals = ['鼠', '牛', '虎', '兔', '龙', '蛇',
                     '马', '羊', '猴', '鸡', '狗', '猪'];
    return animals[(year - 4) % 12];
  }
}
