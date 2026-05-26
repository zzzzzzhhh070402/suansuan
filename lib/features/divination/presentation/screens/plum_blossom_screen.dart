import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/divination_prompts.dart';
import '../../data/hexagram_data.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';

class PlumBlossomScreen extends StatefulWidget {
  const PlumBlossomScreen({super.key});

  @override
  State<PlumBlossomScreen> createState() => _PlumBlossomScreenState();
}

class _PlumBlossomScreenState extends State<PlumBlossomScreen> {
  bool _useTime = true;
  final _num1Controller = TextEditingController();
  final _num2Controller = TextEditingController();
  final _num3Controller = TextEditingController();
  String? _result;
  bool _isAnalyzing = false;
  String? _analysis;

  @override
  void dispose() {
    _num1Controller.dispose();
    _num2Controller.dispose();
    _num3Controller.dispose();
    super.dispose();
  }

  Future<void> _calculate() async {
    int upper, lower, changingLine;
    if (_useTime) {
      final now = DateTime.now();
      upper = (now.year + now.month + now.day) % 8;
      lower = (now.year + now.month + now.day + now.hour + now.second) % 8;
      changingLine = (now.year + now.month + now.day + now.hour + now.minute) % 6;
    } else {
      final n1 = int.tryParse(_num1Controller.text) ?? 0;
      final n2 = int.tryParse(_num2Controller.text) ?? 0;
      final n3 = int.tryParse(_num3Controller.text) ?? 0;
      if (n1 == 0 || n2 == 0 || n3 == 0) return;
      upper = n1 % 8;
      lower = n2 % 8;
      changingLine = n3 % 6;
    }

    final upperName = _trigramName(upper);
    final lowerName = _trigramName(lower);
    final hex = lookupByTrigrams(upperName, lowerName);
    final hexName = hex?.name ?? '未知卦';

    // Build transforming hexagram
    String? transName;
    if (changingLine >= 0 && changingLine < 6) {
      final lineIdx = changingLine + 1;
      final upperLines = _trigramLines(upper);
      final lowerLines = _trigramLines(lower);
      // Flip changing line
      if (lineIdx <= 3) {
        lowerLines[lineIdx] = !lowerLines[lineIdx];
      } else {
        upperLines[lineIdx - 3] = !upperLines[lineIdx - 3];
      }
      final newUpper = _linesToTrigram(upperLines);
      final newLower = _linesToTrigram(lowerLines);
      final transHex = lookupByTrigrams(newUpper, newLower);
      transName = transHex?.name;
    }

    setState(() {
      _result = '${upperName}上${lowerName}下 · $hexName'
          ' · 第${changingLine + 1}爻动';
      _isAnalyzing = true;
      _analysis = null;
    });

    try {
      final ai = DeepSeekService();
      final prompt = DivinationPrompts.plumBlossomPrompt(
        upper == 0 ? 8 : upper,
        lower == 0 ? 8 : lower,
        changingLine + 1,
        hexName: hexName,
        hexJudgement: hex?.judgement ?? '',
        transName: transName,
      );
      final json = await ai.chatJson(
        systemPrompt: DivinationPrompts.system,
        userMessage: prompt,
        temperature: 0.7,
      );
      final analysis = json['analysis'] as String? ?? '';
      if (mounted) setState(() => _analysis = analysis);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('起卦失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  List<bool> _trigramLines(int n) {
    final v = n == 0 ? 0 : n;
    return [(v & 4) != 0, (v & 2) != 0, (v & 1) != 0];
  }

  String _linesToTrigram(List<bool> lines) {
    final v = (lines[0] ? 4 : 0) | (lines[1] ? 2 : 0) | (lines[2] ? 1 : 0);
    return _trigramName(v == 0 ? 0 : v);
  }

  String _trigramName(int n) => switch (n) {
        1 => '乾',
        2 => '兑',
        3 => '离',
        4 => '震',
        5 => '巽',
        6 => '坎',
        7 => '艮',
        0 => '坤',
        _ => '',
      };

  void _reset() {
    setState(() {
      _result = null;
      _analysis = null;
      _num1Controller.clear();
      _num2Controller.clear();
      _num3Controller.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('梅花易数')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            // Method toggle
            Row(
              children: [
                Expanded(
                  child: _toggleButton('时间起卦', _useTime,
                      () => setState(() => _useTime = true)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _toggleButton('数字起卦', !_useTime,
                      () => setState(() => _useTime = false)),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.xxl),
            if (_useTime)
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('时间起卦',
                        style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Text(
                      '取当前时间自动计算',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurface
                            .withValues(alpha: 0.4),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      '${DateTime.now().year}年${DateTime.now().month}月'
                      '${DateTime.now().day}日 ${DateTime.now().hour}时',
                      style: theme.textTheme.bodyMedium,
                    ),
                  ],
                ),
              )
            else
              AppCard(
                child: Column(
                  children: [
                    AppTextField(
                      controller: _num1Controller,
                      label: '第一个三位数',
                      hint: '随意输入一个三位数',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _num2Controller,
                      label: '第二个三位数',
                      hint: '随意输入一个三位数',
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    AppTextField(
                      controller: _num3Controller,
                      label: '第三个三位数',
                      hint: '随意输入一个三位数',
                      keyboardType: TextInputType.number,
                    ),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.xxl),
            if (_result == null)
              AppButton.primary(label: '开始起卦', onPressed: _calculate)
            else ...[
              AppCard(
                child: Column(
                  children: [
                    Text(_result!,
                        style: theme.textTheme.headlineLarge,
                        textAlign: TextAlign.center),
                    const SizedBox(height: 16),
                    if (_isAnalyzing)
                      const Padding(
                        padding: EdgeInsets.all(16),
                        child: CircularProgressIndicator(),
                      )
                    else if (_analysis != null)
                      Text(
                        _analysis!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.7),
                          height: 1.7,
                        ),
                      )
                    else
                      Text(
                        '体用生克分析：体卦为主，用卦为事。'
                        '体用比和，事易成；'
                        '用生体，吉；'
                        '体生用，耗；'
                        '用克体，凶。',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.6),
                          height: 1.6,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              AppButton.secondary(label: '重新起卦', onPressed: _reset),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _toggleButton(String label, bool selected, VoidCallback onTap) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: selected
              ? theme.colorScheme.primary.withValues(alpha: 0.1)
              : theme.colorScheme.surfaceContainerHighest
                  .withValues(alpha: 0.3),
          borderRadius: BorderRadius.circular(10),
          border: selected
              ? Border.all(
                  color:
                      theme.colorScheme.primary.withValues(alpha: 0.3))
              : null,
        ),
        child: Text(label,
            textAlign: TextAlign.center,
            style: TextStyle(
                color: selected
                    ? theme.colorScheme.primary
                    : theme.colorScheme.onSurface
                        .withValues(alpha: 0.6),
                fontWeight:
                    selected ? FontWeight.w600 : FontWeight.w400)),
      ),
    );
  }
}
