abstract class TarotPrompts {
  static const system = '''
你是一位精通塔罗牌的AI占卜师，熟悉维特塔罗体系。
你需要根据用户选择的牌阵和牌面，给出专业的解读。

返回JSON格式。
''';

  static String readingPrompt({
    required String spreadType,
    required List<Map<String, String>> cards,
  }) {
    final cardsStr = cards.map((c) =>
        '位置【${c['position']}】：${c['name']}（${c['isReversed'] == 'true' ? '逆位' : '正位'}）')
        .join('\n');

    return '牌阵：$spreadType\n'
        '抽到的牌：\n$cardsStr\n\n'
        '请返回JSON：\n'
        '{\n'
        '  "positions": [\n'
        '    {\n'
        '      "position": "过去",\n'
        '      "card": {\n'
        '        "id": "0",\n'
        '        "name": "The Fool",\n'
        '        "nameZh": "愚者",\n'
        '        "isMajorArcana": true,\n'
        '        "number": 0,\n'
        '        "uprightMeaning": "新的开始,冒险,天真",\n'
        '        "reversedMeaning": "鲁莽,冒险失败",\n'
        '        "keywords": "开始,自由,冒险",\n'
        '        "element": "风"\n'
        '      },\n'
        '      "isReversed": false,\n'
        '      "interpretation": "结合位置和正逆位的详细解读，200字"\n'
        '    }\n'
        '  ],\n'
        '  "overallInterpretation": "综合所有牌位，给出一段完整的整合解读，300字"\n'
        '}';
  }
}
