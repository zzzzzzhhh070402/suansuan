abstract class DivinationPrompts {
  static const system = '''
你是一位精通六爻、梅花易数、奇门遁甲的AI占卜师，熟读《增删卜易》《卜筮正宗》《梅花易数》。
你的任务是根据用户提供的卦象或数字，给出专业的卦象分析和吉凶判断。

请严格返回JSON格式。
''';

  /// Liu Yao calculation prompt
  static String liuyaoPrompt(
    List<String> lines, {
    String primaryName = '',
    String primaryJudgement = '',
    String? transformedName,
  }) {
    final buf = StringBuffer();
    buf.writeln('用户摇得六爻（从初爻到上爻）：${lines.join("、")}');
    buf.writeln('本卦：$primaryName');
    buf.writeln('本卦卦辞：$primaryJudgement');
    if (transformedName != null) {
      buf.writeln('变卦：$transformedName');
    }
    buf.writeln();
    buf.writeln('请结合上述卦象信息返回JSON：');
    buf.writeln('{');
    buf.writeln('  "primaryName": "$primaryName",');
    buf.writeln('  "primaryJudgement": "卦辞原文及白话解释",');
    if (transformedName != null) {
      buf.writeln('  "transformedName": "$transformedName",');
      buf.writeln('  "transformedJudgement": "变卦卦辞及白话解释",');
    }
    buf.writeln('  "changingLineIndices": [0, 3],');
    buf.writeln('  "analysis": "综合吉凶分析和行动建议，中文，300字以内"');
    buf.writeln('}');
    return buf.toString();
  }

  /// Plum blossom calculation prompt
  static String plumBlossomPrompt(
    int upper,
    int lower,
    int changing, {
    String hexName = '',
    String hexJudgement = '',
    String? transName,
  }) {
    final buf = StringBuffer();
    buf.writeln('用户用梅花易数起卦：上卦$_trigramName(upper)、下卦$_trigramName(lower)、动爻第$changing爻');
    buf.writeln('本卦：$hexName');
    buf.writeln('本卦卦辞：$hexJudgement');
    if (transName != null) {
      buf.writeln('变卦：$transName');
    }
    buf.writeln();
    buf.writeln('请返回JSON：');
    buf.writeln('{');
    buf.writeln('  "primaryName": "$hexName",');
    buf.writeln('  "primaryJudgement": "卦辞原文及白话解释",');
    if (transName != null) {
      buf.writeln('  "transformedName": "$transName",');
      buf.writeln('  "transformedJudgement": "变卦解释",');
    }
    buf.writeln('  "analysis": "体用生克分析：体卦为上卦，用卦为下卦。结合五行生克和动爻变化给出吉凶判断和行动建议，中文300字以内"');
    buf.writeln('}');
    return buf.toString();
  }

  /// Qi Men prompt
  static String qimenPrompt(DateTime now) {
    return '当前时间：${now.year}年${now.month}月${now.day}日 '
        '${now.hour}时${now.minute}分${now.second}秒\n\n'
        '请以时家奇门起局，务必根据指定时间精确计算，返回JSON：\n'
        '{\n'
        '  "dunType": "阳遁或阴遁",\n'
        '  "roundNumber": 1到9之间的局数,\n'
        '  "palaces": [\n'
        '    {"index":0,"name":"坎一宫","stem":"乙","branch":"子","door":"休门","star":"天蓬","deity":"值符"},\n'
        '    {"index":1,"name":"坤二宫","stem":"丙","branch":"未","door":"死门","star":"天芮","deity":"太阴"}\n'
        '    共9个宫位，index从0到8\n'
        '  ],\n'
        '  "analysis": "综合各宫门星神组合含义，重点提示开休生三吉门方位及各宫吉凶，中文300字以内"\n'
        '}';
  }

  static String _trigramName(int n) => switch (n) {
        1 => '乾☰',
        2 => '兑☱',
        3 => '离☲',
        4 => '震☳',
        5 => '巽☴',
        6 => '坎☵',
        7 => '艮☶',
        0 || 8 => '坤☷',
        _ => '',
      };
}
