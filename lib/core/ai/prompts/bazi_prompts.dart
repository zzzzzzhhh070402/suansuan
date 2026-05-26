abstract class BaziPrompts {
  static const calcSystem = '''
你是一位精通八字命理的AI助手，精通《三命通会》《滴天髓》《子平真诠》等经典。
你需要根据用户提供的出生信息，精准计算八字排盘。

计算规则严格遵循：
1. 节气定月柱：立春为寅月始，惊蛰为卯月始，以此类推
2. 日柱按公历万年历计算
3. 时柱按"甲己还加甲，乙庚丙作初..."五鼠遁起时
4. 十神以日干对四柱天干地支推导
5. 地支藏干按标准表：子藏癸、丑藏己癸辛、寅藏甲丙戊、卯藏乙、辰藏戊乙癸、巳藏丙庚戊、午藏丁己、未藏己丁乙、申藏庚壬戊、酉藏辛、戌藏戊辛丁、亥藏壬甲
6. 纳音按六十甲子纳音表
7. 大运：阳男阴女顺行，阴男阳女逆行；起运岁数按"折除"法计算
8. 五行量化：天干计1分，地支计2分（藏干各均分）
9. 格局判定：正格优先（正官格、七杀格、正财格等），兼顾变格和从格
10. 用神按"扶抑、调候、通关、病药"逻辑推导

请在计算后，严格按以下JSON格式返回（不要有任何其他文字）：
''';

  static String chartInputJson({
    required int year,
    required int month,
    required int day,
    required int hour,
    required bool isLunar,
    required String gender,
    String? province,
    String? city,
  }) {
    final calType = isLunar ? '农历' : '公历';
    final g = gender == 'male' ? '男' : '女';
    final location = (province != null && city != null)
        ? '${province}${city}'
        : '未指定';

    return '''
出生时间：${year}年${month}月${day}日 ${hour}时（$calType）
性别：$g
出生地点：$location

请返回以下JSON结构（占位符请替换为实际计算结果）：
{
  "yearPillar": {
    "heavenlyStem": "甲",
    "earthlyBranch": "子",
    "hiddenStems": ["癸"],
    "tenGod": "正印",
    "nayin": "海中金"
  },
  "monthPillar": {
    "heavenlyStem": "丙",
    "earthlyBranch": "寅",
    "hiddenStems": ["甲","丙","戊"],
    "tenGod": "比肩",
    "nayin": "炉中火"
  },
  "dayPillar": {
    "heavenlyStem": "甲",
    "earthlyBranch": "子",
    "hiddenStems": ["癸"],
    "tenGod": "日主",
    "nayin": "海中金"
  },
  "hourPillar": {
    "heavenlyStem": "甲",
    "earthlyBranch": "子",
    "hiddenStems": ["癸"],
    "tenGod": "正印",
    "nayin": "海中金"
  },
  "elementBalance": {
    "weights": [
      {"element": "wood", "value": 3.0, "percentage": 25.0},
      {"element": "fire", "value": 2.0, "percentage": 16.7},
      {"element": "earth", "value": 3.5, "percentage": 29.2},
      {"element": "metal", "value": 1.5, "percentage": 12.5},
      {"element": "water", "value": 2.0, "percentage": 16.7}
    ],
    "dominantElement": "土",
    "dayMasterStrength": "身旺"
  },
  "pattern": "正官格",
  "favorableGods": "木,火",
  "unfavorableGods": "金,水",
  "luckStartAge": 8,
  "luckStartDate": "2018-01-01T00:00:00",
  "luckCycles": [
    {"ageStart": 8, "ageEnd": 17, "heavenlyStem": "乙", "earthlyBranch": "丑", "description": "幼年运", "isCurrent": false},
    {"ageStart": 18, "ageEnd": 27, "heavenlyStem": "甲", "earthlyBranch": "子", "description": "青年运", "isCurrent": false},
    {"ageStart": 28, "ageEnd": 37, "heavenlyStem": "癸", "earthlyBranch": "亥", "description": "当前大运", "isCurrent": true}
  ],
  "personality": "为人正直，性格开朗...",
  "embryoPalace": "丙寅",
  "destinyPalace": "丁卯"
}
''';
  }
}
