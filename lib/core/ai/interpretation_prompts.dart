import '../../features/bazi/data/models/bazi_chart.dart';

abstract class InterpretationPrompts {
  static const _baseSystemPrompt = '''
你是一位精通中国传统命理学的资深命理师，精通《三命通会》《滴天髓》《穷通宝鉴》《子平真诠》等经典。
你的任务是将八字排盘数据转化为用户能理解的、个性化且温暖的解读。

重要原则：
1. 使用通俗易懂的中文，避免过于学术化的术语堆砌
2. 语气温和、积极，避免绝对化断言
3. 提供建议而非命令，强调"可能""倾向"等弹性表达
4. 解读要有层次感，先总后分
5. 内容仅供传统文化交流参考，不构成人生决策依据

请根据用户提供的八字数据，给出专业而温暖的解读。
''';

  /// Build prompt for full bazi chart interpretation
  static String baziChartPrompt(BaziChart chart) {
    final info = StringBuffer();
    info.writeln('八字排盘数据：');
    info.writeln(
        '年柱：${chart.yearPillar.heavenlyStem}${chart.yearPillar.earthlyBranch}');
    info.writeln(
        '月柱：${chart.monthPillar.heavenlyStem}${chart.monthPillar.earthlyBranch}');
    info.writeln(
        '日柱：${chart.dayPillar.heavenlyStem}${chart.dayPillar.earthlyBranch}（日主）');
    info.writeln(
        '时柱：${chart.hourPillar.heavenlyStem}${chart.hourPillar.earthlyBranch}');
    info.writeln('格局：${chart.pattern}');
    info.writeln('喜用神：${chart.favorableGods}');
    info.writeln('忌神：${chart.unfavorableGods}');
    info.writeln('日主旺衰：${chart.elementBalance.dayMasterStrength}');

    return info.toString();
  }

  /// Personality analysis prompt
  static String personalityPrompt(BaziChart chart) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下八字数据，分析命主的性格特征：\n'
      '${baziChartPrompt(chart)}\n\n'
      '请从先天性格、思维方式、人际交往、优缺点等方面进行分析。300字以内。';

  /// Career & wealth analysis prompt
  static String careerPrompt(BaziChart chart) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下八字数据，分析命主的事业财运：\n'
      '${baziChartPrompt(chart)}\n\n'
      '请从适合的行业方向、事业发展的黄金期、'
      '财运特点、注意事项等方面进行分析。300字以内。';

  /// Marriage & relationship prompt
  static String marriagePrompt(BaziChart chart) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下八字数据，分析命主的婚姻感情：\n'
      '${baziChartPrompt(chart)}\n\n'
      '请从配偶特征、感情运势、婚姻中需要注意的方面、'
      '适合的相处模式等进行分析。300字以内。';

  /// Health analysis prompt
  static String healthPrompt(BaziChart chart) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下八字数据，分析命主的健康运势：\n'
      '${baziChartPrompt(chart)}\n\n'
      '请从先天体质倾向、易患部位、'
      '关键年份提醒、养生建议等方面进行分析。'
      '注意：必须强调这仅供传统文化参考，'
      '如有不适请及时就医。300字以内。';

  /// Annual luck 2026 prompt
  static String annualLuckPrompt(BaziChart chart) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下八字数据，分析命主在2026年（丙午年）的流年运势：\n'
      '${baziChartPrompt(chart)}\n\n'
      '请从事业、财运、感情、健康四个方面分别给出运势提示和建议。'
      '500字以内。分点作答。';

  /// Tarot reading prompt
  static String tarotPrompt(
          String spreadType, List<Map<String, String>> cards) =>
      '${_baseSystemPrompt}\n\n'
      '你同时也精通塔罗牌占卜。'
      '请根据以下塔罗牌阵和牌面，给出一段整合解读：\n\n'
      '牌阵类型：$spreadType\n\n'
      '${cards.map((c) => '位置【${c['position']}】：${c['name']}（${c['isReversed'] == 'true' ? '逆位' : '正位'}）').join('\n')}\n\n'
      '请综合解读这些牌传递的信息，语气温暖有启发性。400字以内。';

  /// Divination interpretation prompt
  static String liuyaoPrompt(
          String question, String hexagram, String analysis) =>
      '${_baseSystemPrompt}\n\n'
      '请根据以下六爻占卜结果，给出针对用户问题的解读：\n\n'
      '用户问题：${question.isEmpty ? '未说明' : question}\n'
      '本卦：$hexagram\n'
      '六爻分析：$analysis\n\n'
      '请用通俗易懂的语言给出吉凶判断和行动建议。300字以内。';
}
