import 'package:flutter/material.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/divination_prompts.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';

class QimenScreen extends StatefulWidget {
  const QimenScreen({super.key});

  @override
  State<QimenScreen> createState() => _QimenScreenState();
}

class _QimenScreenState extends State<QimenScreen> {
  bool _isLoading = false;
  Map<String, dynamic>? _chartData;

  Future<void> _generate() async {
    setState(() => _isLoading = true);
    try {
      final ai = DeepSeekService();
      final prompt = DivinationPrompts.qimenPrompt(DateTime.now());
      final json = await ai.chatJson(
        systemPrompt: DivinationPrompts.system,
        userMessage: prompt,
        temperature: 0.7,
        maxTokens: 4096,
      );
      if (mounted) setState(() => _chartData = json);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('排盘失败: $e')),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _reset() {
    setState(() => _chartData = null);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(title: const Text('奇门遁甲')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          children: [
            Text(
              '奇门遁甲（简版）',
              style: theme.textTheme.displayMedium,
            ),
            const SizedBox(height: 8),
            Text(
              '基于当前时空起局',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: AppSpacing.xxl),
            if (_isLoading)
              const Center(child: CircularProgressIndicator()),
            if (!_isLoading && _chartData == null)
              AppButton.primary(label: '排盘', onPressed: _generate),
            if (_chartData != null) ...[
              // AI-generated chart display
              AppCard(
                child: Column(
                  children: [
                    Text(
                      '${_chartData!['dunType'] ?? ''} · '
                      '第${_chartData!['roundNumber'] ?? ''}局',
                      style: const TextStyle(
                          fontWeight: FontWeight.w600, fontSize: 16),
                    ),
                    const SizedBox(height: 16),
                    if (_chartData!['palaces'] != null)
                      GridView.count(
                        crossAxisCount: 3,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        mainAxisSpacing: 2,
                        crossAxisSpacing: 2,
                        children: (_chartData!['palaces'] as List<dynamic>)
                            .map((p) {
                          final palace = p as Map<String, dynamic>;
                          return Container(
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: theme.colorScheme.onSurface
                                    .withValues(alpha: 0.1),
                              ),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Center(
                              child: Text(
                                '${palace['name'] ?? ''}\n'
                                '${palace['star'] ?? ''}\n'
                                '${palace['door'] ?? ''}',
                                textAlign: TextAlign.center,
                                style: theme.textTheme.bodySmall,
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                  ],
                ),
              ),
              if (_chartData!['analysis'] != null) ...[
                const SizedBox(height: 16),
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('AI分析',
                          style: theme.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(
                        _chartData!['analysis'] as String,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.7),
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 16),
              AppButton.secondary(label: '重新排盘', onPressed: _reset),
            ],
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
