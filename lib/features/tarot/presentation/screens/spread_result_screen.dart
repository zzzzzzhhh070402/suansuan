import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/tarot_prompts.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/paywall_banner.dart';

class SpreadResultScreen extends StatefulWidget {
  const SpreadResultScreen({super.key, required this.readingId});
  final String readingId;

  @override
  State<SpreadResultScreen> createState() => _SpreadResultScreenState();
}

class _SpreadResultScreenState extends State<SpreadResultScreen> {
  final _revealedCards = <int>{};
  bool _isAnalyzing = false;
  Map<String, dynamic>? _aiResult;

  List<Map<String, String>> get _cards {
    try {
      final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
      if (extra != null && extra['cards'] != null) {
        return (extra['cards'] as List<dynamic>)
            .map((c) => Map<String, String>.from(c as Map))
            .toList();
      }
    } catch (_) {}
    return [];
  }

  String get _spreadType {
    try {
      final extra = GoRouterState.of(context).extra as Map<String, dynamic>?;
      return extra?['spreadType'] as String? ?? 'three';
    } catch (_) {
      return 'three';
    }
  }

  static const _singleLabels = ['指引'];
  static const _threeLabels = ['过去', '现在', '未来'];
  static const _celticLabels = [
    '现状', '阻碍', '基础', '过去', '目标', '未来',
    '态度', '环境', '希望与恐惧', '结果'
  ];

  List<String> get _positionLabels {
    return switch (_spreadType) {
      'single' => _singleLabels,
      'three' => _threeLabels,
      'celtic' => _celticLabels,
      _ => _threeLabels,
    };
  }

  void _reveal(int index) => setState(() => _revealedCards.add(index));
  void _revealAll() => setState(() => _revealedCards.addAll(
      List.generate(_cards.length, (i) => i)));

  Future<void> _getAIInterpretation() async {
    setState(() => _isAnalyzing = true);
    try {
      final ai = DeepSeekService();
      final cardsWithPositions = _cards.asMap().entries.map((e) {
        final idx = e.key;
        final card = e.value;
        final labels = _positionLabels;
        final position = idx < labels.length ? labels[idx] : '牌位${idx + 1}';
        return {
          'position': position,
          'name': card['name'] ?? '',
          'nameZh': card['nameZh'] ?? '',
          'isReversed': card['isReversed'] ?? 'false',
          'uprightMeaning': card['uprightMeaning'] ?? '',
          'reversedMeaning': card['reversedMeaning'] ?? '',
          'keywords': card['keywords'] ?? '',
        };
      }).toList();

      final prompt = TarotPrompts.readingPrompt(
        spreadType: _spreadType,
        cards: cardsWithPositions,
      );
      final json = await ai.chatJson(
        systemPrompt: TarotPrompts.system,
        userMessage: prompt,
        temperature: 0.8,
      );
      if (mounted) setState(() => _aiResult = json);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('AI解读失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isAnalyzing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cards = _cards;
    final allRevealed = _revealedCards.length >= cards.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('塔罗解读'),
        actions: [
          if (!allRevealed)
            TextButton(onPressed: _revealAll, child: const Text('全部翻开')),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            // Cards grid
            Row(
              children: List.generate(cards.length, (index) {
                final isRevealed = _revealedCards.contains(index);
                final card = cards[index];
                final isReversed = card['isReversed'] == 'true';
                final labels = _positionLabels;
                final position = index < labels.length ? labels[index] : '牌${index + 1}';
                return Expanded(
                  child: GestureDetector(
                    onTap: () => _reveal(index),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 600),
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      height: 180,
                      decoration: BoxDecoration(
                        color: isRevealed
                            ? theme.colorScheme.surface
                            : theme.colorScheme.primary
                                .withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isRevealed
                              ? theme.colorScheme.primary
                                  .withValues(alpha: 0.3)
                              : theme.colorScheme.onSurface
                                  .withValues(alpha: 0.1),
                        ),
                      ),
                      child: isRevealed
                          ? Padding(
                              padding: const EdgeInsets.all(8),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(position,
                                      style: theme.textTheme.labelSmall
                                          ?.copyWith(
                                              color: theme.colorScheme.primary,
                                              fontWeight: FontWeight.w600)),
                                  const SizedBox(height: 4),
                                  Text(
                                    card['nameZh'] ?? card['name'] ?? '',
                                    style: theme.textTheme.titleSmall
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: theme.colorScheme.primary,
                                    ),
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    isReversed ? '逆位' : '正位',
                                    style: theme.textTheme.bodySmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                      color: isReversed
                                          ? theme.colorScheme.error
                                          : theme.colorScheme.secondary,
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : const Center(
                              child: Icon(Icons.style_outlined,
                                  size: 32, color: Colors.white38)),
                    ),
                  ),
                );
              }),
            ),
            // Show card meanings after reveal
            if (allRevealed)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Column(
                  children: List.generate(cards.length, (index) {
                    final card = cards[index];
                    final isReversed = card['isReversed'] == 'true';
                    final labels = _positionLabels;
                    final position =
                        index < labels.length ? labels[index] : '牌${index + 1}';
                    final meaning = isReversed
                        ? (card['reversedMeaning'] ?? '')
                        : (card['uprightMeaning'] ?? '');
                    final keywords = card['keywords'] ?? '';
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: AppCard(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text('$position — ',
                                    style: theme.textTheme.titleMedium
                                        ?.copyWith(fontWeight: FontWeight.w600)),
                                Expanded(
                                  child: Text(
                                      '${card['nameZh'] ?? card['name'] ?? ''}${isReversed ? " (逆位)" : " (正位)"}',
                                      style: theme.textTheme.titleMedium
                                          ?.copyWith(
                                              color: theme.colorScheme.primary,
                                              fontWeight: FontWeight.w600)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Text('关键词：$keywords',
                                style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.secondary)),
                            const SizedBox(height: 6),
                            Text(meaning,
                                style: theme.textTheme.bodyMedium?.copyWith(
                                    color: theme.colorScheme.onSurface
                                        .withValues(alpha: 0.7),
                                    height: 1.5)),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            const SizedBox(height: AppSpacing.sectionGap),

            // AI interpretation
            if (allRevealed && _aiResult == null && !_isAnalyzing)
              AppButton.primary(
                label: 'AI解读牌阵',
                onPressed: _getAIInterpretation,
              ),

            if (_isAnalyzing)
              const Padding(
                padding: EdgeInsets.all(32),
                child: Column(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('AI正在解读...'),
                  ],
                ),
              ),

            if (_aiResult != null) ...[
              // Per-position interpretations
              if (_aiResult!['positions'] != null)
                for (final pos
                    in (_aiResult!['positions'] as List<dynamic>)) ...[
                  _interpretationCard(
                    context,
                    pos as Map<String, dynamic>,
                    theme,
                  ),
                  const SizedBox(height: 12),
                ],

              // Overall interpretation
              if (_aiResult!['overallInterpretation'] != null) ...[
                const SizedBox(height: AppSpacing.lg),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('综合解读', style: theme.textTheme.headlineMedium),
                      const SizedBox(height: 12),
                      Text(
                        _aiResult!['overallInterpretation'] as String,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.7),
                          height: 1.7,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                const PaywallBanner(
                  message: '升级会员查看完整塔罗牌详细释义',
                ),
              ],
            ],

            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _interpretationCard(
      BuildContext context, Map<String, dynamic> pos, ThemeData theme) {
    final card = pos['card'] as Map<String, dynamic>? ?? {};
    final isReversed = pos['isReversed'] as bool? ?? false;

    return AppCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(pos['position'] as String? ?? '',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.w600)),
              const SizedBox(width: 8),
              Text('— ${card['nameZh'] ?? card['name'] ?? ''}',
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w600,
                  )),
              if (isReversed)
                Text(' (逆)',
                    style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.error)),
            ],
          ),
          const SizedBox(height: 8),
          if (card['keywords'] != null)
            Text('关键词：${card['keywords']}',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.secondary,
                  fontWeight: FontWeight.w500,
                )),
          const SizedBox(height: 12),
          Text(pos['interpretation'] as String? ?? '',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.7),
                height: 1.6,
              )),
        ],
      ),
    );
  }
}
