abstract class ZiweiPrompts {
  static const calcSystem = '''
你是一位精通紫微斗数的AI助手，精通《紫微斗数全书》《紫微斗数全集》，以及中州派、三合派技法。
你需要根据出生信息，精准安星布宫。

计算规则：
1. 安命宫：按生月（寅月为1）和生时（子时起1）定命宫地支
2. 安身宫：同法从寅宫起数
3. 定十二宫：命宫起逆排十二宫（命宫、兄弟、夫妻、子女、财帛、疾厄、迁移、交友、官禄、田宅、福德、父母）
4. 起寅首天干：用五虎遁（甲己之年丙作首）
5. 安紫微星：按农历生日除以局数（水2、木3、金4、土5、火6），从寅宫起紫微
6. 安十四主星表：紫微→天机逆行，紫微→太阳、武曲、天同顺行等标准口诀
7. 安辅星：左右昌曲魁钺禄存羊陀火铃
8. 生年天干四化：甲廉破武阳、乙机梁紫阴...等标准口诀
9. 大限：阳男阴女顺行，阴男阳女逆行，每宫十年

请严格返回以下JSON格式：
''';

  static String chartInputJson({
    required int year,
    required int month,
    required int day,
    required int hour,
    required bool isLunar,
    required String gender,
  }) {
    final calType = isLunar ? '农历' : '公历';
    final g = gender == 'male' ? '男' : '女';

    return '''
出生：${year}年${month}月${day}日 ${hour}时（$calType）性别：$g

返回JSON：
{
  "palaces": [
    {"name":"命宫","heavenlyStem":"甲","earthlyBranch":"子","majorStars":[{"name":"紫微","isMajor":true,"brightness":"miao"}],"minorStars":[{"name":"文昌","isMajor":false}],"isBodyPalace":false,"status":null,"index":0},
    {"name":"兄弟宫","heavenlyStem":"乙","earthlyBranch":"丑","majorStars":[{"name":"天机","isMajor":true,"brightness":"wang"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":1},
    {"name":"夫妻宫","heavenlyStem":"丙","earthlyBranch":"寅","majorStars":[],"minorStars":[{"name":"文曲","isMajor":false}],"isBodyPalace":false,"status":null,"index":2},
    {"name":"子女宫","heavenlyStem":"丁","earthlyBranch":"卯","majorStars":[{"name":"太阳","isMajor":true,"brightness":"miao"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":3},
    {"name":"财帛宫","heavenlyStem":"戊","earthlyBranch":"辰","majorStars":[{"name":"武曲","isMajor":true,"brightness":"wang"},{"name":"天府","isMajor":true,"brightness":"miao"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":4},
    {"name":"疾厄宫","heavenlyStem":"己","earthlyBranch":"巳","majorStars":[{"name":"天同","isMajor":true,"brightness":"de"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":5},
    {"name":"迁移宫","heavenlyStem":"庚","earthlyBranch":"午","majorStars":[{"name":"廉贞","isMajor":true,"brightness":"wang"},{"name":"七杀","isMajor":true,"brightness":"wang"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":6},
    {"name":"交友宫","heavenlyStem":"辛","earthlyBranch":"未","majorStars":[],"minorStars":[],"isBodyPalace":false,"status":null,"index":7},
    {"name":"官禄宫","heavenlyStem":"壬","earthlyBranch":"申","majorStars":[{"name":"太阴","isMajor":true,"brightness":"miao"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":8},
    {"name":"田宅宫","heavenlyStem":"癸","earthlyBranch":"酉","majorStars":[{"name":"贪狼","isMajor":true,"brightness":"ping"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":9},
    {"name":"福德宫","heavenlyStem":"甲","earthlyBranch":"戌","majorStars":[{"name":"巨门","isMajor":true,"brightness":"xian"}],"minorStars":[],"isBodyPalace":false,"status":null,"index":10},
    {"name":"父母宫","heavenlyStem":"乙","earthlyBranch":"亥","majorStars":[{"name":"天相","isMajor":true,"brightness":"wang"}],"minorStars":[],"isBodyPalace":true,"status":null,"index":11}
  ],
  "transformations": [
    {"type":"化禄","star":"廉贞","palace":"迁移宫","description":"外出有贵人相助"},
    {"type":"化权","star":"武曲","palace":"财帛宫","description":"理财有方"},
    {"type":"化科","star":"天机","palace":"兄弟宫","description":"兄弟和睦"},
    {"type":"化忌","star":"巨门","palace":"福德宫","description":"思虑过多"}
  ],
  "specialPatterns": ["君臣庆会"],
  "bodyPalaceIndex": 11,
  "destinyPalaceIndex": 0
}
注意：
- brightness必须是 miao/wang/de/li/ping/bu/xian 之一
- index从0到11对应十二宫
- bodyPalaceIndex是身宫所在的宫位index
- 十四主星必须出现在正确的宫位中
''';
  }
}
