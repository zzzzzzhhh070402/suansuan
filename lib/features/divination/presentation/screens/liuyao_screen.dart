import 'dart:math';
import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/divination_prompts.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../data/models/hexagram.dart';
import '../../data/hexagram_data.dart';

class LiuyaoScreen extends StatefulWidget {
  const LiuyaoScreen({super.key});

  @override
  State<LiuyaoScreen> createState() => _LiuyaoScreenState();
}

class _LiuyaoScreenState extends State<LiuyaoScreen>
    with TickerProviderStateMixin {
  final _questionController = TextEditingController();
  final _lines = <LineType>[];
  int _currentToss = 1;
  bool _isTossing = false;
  bool _isAnalyzing = false;
  String? _analysis;
  late final AnimationController _coinController;
  late final Animation<double> _coinAnimation;

  @override
  void initState() {
    super.initState();
    _coinController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _coinAnimation = Tween(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _coinController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _questionController.dispose();
    _coinController.dispose();
    super.dispose();
  }

  LineType _generateLine() {
    final rng = Random();
    // Simulate 3 coins: each coin is 2 (yin) or 3 (yang)
    final coins = List.generate(3, (_) => rng.nextInt(2) * 2 + 2);
    final total = coins.fold(0, (a, b) => a + b);
    return switch (total) {
      6 => LineType.oldYin,     // 2+2+2
      7 => LineType.youngYang,  // 2+2+3
      8 => LineType.youngYin,   // 2+3+3
      9 => LineType.oldYang,    // 3+3+3
      _ => LineType.youngYang,
    };
  }

  Future<void> _toss() async {
    setState(() => _isTossing = true);
    _coinController.reset();
    await _coinController.forward();
    final line = _generateLine();
    setState(() {
      _lines.add(line);
      _currentToss++;
      _isTossing = false;
    });
  }

  void _reset() {
    setState(() {
      _lines.clear();
      _currentToss = 1;
      _analysis = null;
    });
  }

  Future<void> _analyzeResult() async {
    setState(() => _isAnalyzing = true);
    try {
      final ai = DeepSeekService();
      final lineLabels = _lines.map((l) => l.label).toList();
      final primaryName = _hexagramName(_lines);
      final transformedName = _transformedHexagramName(_lines);
      final yangLines = List<bool>.filled(7, false);
      for (int i = 0; i < 6; i++) {
        yangLines[i + 1] = _lines[i].isYang;
      }
      final primaryHex = lookupHexagram(yangLines);
      final json = await ai.chatJson(
        systemPrompt: DivinationPrompts.system,
        userMessage: DivinationPrompts.liuyaoPrompt(
          lineLabels,
          primaryName: primaryName,
          primaryJudgement: primaryHex?.judgement ?? '',
          transformedName: transformedName != '无变卦' ? transformedName : null,
        ),
        temperature: 0.7,
      );
      final analysis = json['analysis'] as String? ?? '';
      if (mounted) setState(() => _analysis = analysis);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('解卦失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isComplete = _lines.length >= 6;

    return Scaffold(
      appBar: AppBar(title: const Text('六爻起卦')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            // Question input
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('心中默念所问之事',
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _questionController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      hintText: '所问何事？（选填）',
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            // Toss progress
            Text(
              isComplete
                  ? '六爻已成'
                  : '第 $_currentToss/6 次摇卦',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 24),
            // Animated coins
            if (!isComplete)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (i) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: AnimatedBuilder(
                      animation: _coinAnimation,
                      builder: (context, child) {
                        return Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.rotationY(
                              _coinAnimation.value * pi * 2 * (i + 1)),
                          child: Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: _coinAnimation.value < 0.5
                                  ? const Color(0xFFFFD54F)
                                  : Colors.grey.shade300,
                              border: Border.all(
                                  color: theme.colorScheme.outline,
                                  width: 2),
                            ),
                            child: Center(
                              child: Text(
                                _coinAnimation.value < 0.5 ? '正' : '反',
                                style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 16),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  );
                }),
              ),
            const SizedBox(height: 24),
            // Hexagram display
            if (_lines.isNotEmpty)
              AppCard(
                child: Column(
                  children: [
                    // Lines bottom to top
                    ...List.generate(_lines.length, (i) {
                      final line = _lines[_lines.length - 1 - i];
                      return _lineWidget(
                          context, line, i + 1, line.isChanging, theme);
                    }),
                    if (_lines.length < 6)
                      for (int i = _lines.length; i < 6; i++)
                        _lineWidget(context, LineType.youngYang, i + 1,
                            false, theme,
                            placeholder: true),
                    if (isComplete)
                      Padding(
                        padding: const EdgeInsets.only(top: 16),
                        child: Column(
                          children: [
                            Text(
                              '本卦：${_hexagramName(_lines)}',
                              style: theme.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            if (_lines.any((l) => l.isChanging)) ...[
                              const SizedBox(height: 4),
                              Text(
                                '变卦：${_transformedHexagramName(_lines)}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                  color: theme.colorScheme.primary,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                  ],
                ),
              ),
            const SizedBox(height: AppSpacing.xxl),
            if (!isComplete)
              AppButton.primary(
                label: _isTossing ? '摇卦中...' : '摇卦',
                onPressed: _isTossing ? null : _toss,
              ),
            if (isComplete) ...[
              AppButton.primary(
                label: '查看详细解卦',
                loading: _isAnalyzing,
                onPressed: _isAnalyzing ? null : _analyzeResult,
              ),
              const SizedBox(height: 12),
              AppButton.secondary(label: '重新摇卦', onPressed: _reset),
            ],
            if (_analysis != null) ...[
              const SizedBox(height: AppSpacing.lg),
              AppCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('AI解读',
                        style: theme.textTheme.titleMedium
                            ?.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 12),
                    Text(_analysis!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          height: 1.7,
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.7),
                        )),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _lineWidget(BuildContext context, LineType type, int position,
      bool changing, ThemeData theme,
      {bool placeholder = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          SizedBox(
            width: 24,
            child: Text(
              placeholder ? '—' : '第$position爻',
              style: theme.textTheme.labelSmall?.copyWith(
                color: placeholder
                    ? theme.colorScheme.onSurface.withValues(alpha: 0.2)
                    : theme.colorScheme.onSurface.withValues(alpha: 0.4),
              ),
            ),
          ),
          Expanded(
            child: placeholder
                ? Divider(
                    color: theme.colorScheme.onSurface.withValues(alpha: 0.1))
                : Container(
                    height: 2,
                    decoration: BoxDecoration(
                      color: type.isYang
                          ? theme.colorScheme.onSurface
                          : theme.colorScheme.onSurface
                              .withValues(alpha: 0.3),
                    ),
                    child: type.isYang
                        ? null
                        : Row(
                            children: const [
                              Spacer(flex: 1),
                              Expanded(flex: 3, child: Divider()),
                              Spacer(flex: 1),
                            ],
                          ),
                  ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 50,
            child: placeholder
                ? null
                : Text(
                    changing ? '${type.label}→' : type.label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: changing
                          ? theme.colorScheme.error
                          : theme.colorScheme.onSurface
                              .withValues(alpha: 0.4),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  String _hexagramName(List<LineType> lines) {
    if (lines.length < 6) return '...';
    final yangLines = List<bool>.filled(7, false);
    for (int i = 0; i < 6; i++) {
      yangLines[i + 1] = lines[i].isYang;
    }
    final hex = lookupHexagram(yangLines);
    return hex?.name ?? '未知卦';
  }

  String _transformedHexagramName(List<LineType> lines) {
    if (lines.length < 6) return '...';
    if (!lines.any((l) => l.isChanging)) return '无变卦';
    final yangLines = List<bool>.filled(7, false);
    for (int i = 0; i < 6; i++) {
      // Changing lines flip
      yangLines[i + 1] = lines[i].isChanging ? !lines[i].isYang : lines[i].isYang;
    }
    final hex = lookupHexagram(yangLines);
    return hex?.name ?? '未知卦';
  }
}
