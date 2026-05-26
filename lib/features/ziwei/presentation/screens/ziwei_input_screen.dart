import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/constants/time_periods.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/ziwei_prompts.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../bazi/data/models/gender.dart';

class ZiweiInputScreen extends StatefulWidget {
  const ZiweiInputScreen({super.key});

  @override
  State<ZiweiInputScreen> createState() => _ZiweiInputScreenState();
}

class _ZiweiInputScreenState extends State<ZiweiInputScreen> {
  bool _isLunar = false;
  DateTime _birthDate = DateTime(1990, 1, 1);
  int _birthHour = 0;
  Gender _gender = Gender.male;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentPeriod = TimePeriod.fromHour(_birthHour);

    return Scaffold(
      appBar: AppBar(title: const Text('紫微斗数')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '排盘信息',
              style: theme.textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              '与八字排盘共用出生信息',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurface.withValues(alpha: 0.5),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
            // Calendar toggle
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('日历类型',
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _segmentedButton('公历', !_isLunar,
                            () => setState(() => _isLunar = false)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _segmentedButton('农历', _isLunar,
                            () => setState(() => _isLunar = true)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('出生日期',
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        '${_birthDate.year}年${_birthDate.month}月${_birthDate.day}日',
                        style: theme.textTheme.bodyLarge,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('出生时辰',
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 4),
                  Text('紫微斗数以时辰定命宫',
                      style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.colorScheme.onSurface
                              .withValues(alpha: 0.4))),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _pickTime,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 14),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              '${currentPeriod.name}（${currentPeriod.range}）',
                              style: theme.textTheme.bodyLarge,
                            ),
                          ),
                          Icon(Icons.chevron_right,
                              color: theme.colorScheme.onSurface
                                  .withValues(alpha: 0.3)),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('性别',
                      style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _segmentedButton('男', _gender == Gender.male,
                            () => setState(() => _gender = Gender.male)),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _segmentedButton('女', _gender == Gender.female,
                            () => setState(() => _gender = Gender.female)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
            AppButton.primary(
              label: '开始排盘',
              loading: _isLoading,
              onPressed: _isLoading ? null : _handleSubmit,
            ),
            const SizedBox(height: AppSpacing.xxl),
            Center(
              child: Text(
                '内容仅供传统文化交流，不作为人生决策依据。',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color:
                      theme.colorScheme.onSurface.withValues(alpha: 0.35),
                ),
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _segmentedButton(
      String label, bool selected, VoidCallback onTap) {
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
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: selected
                ? theme.colorScheme.primary
                : theme.colorScheme.onSurface.withValues(alpha: 0.6),
            fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _birthDate,
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      locale: const Locale('zh'),
    );
    if (date != null) setState(() => _birthDate = date);
  }

  Future<void> _pickTime() async {
    final hour = await showDialog<int>(
      context: context,
      builder: (context) => SimpleDialog(
        title: const Text('选择出生时辰'),
        children: TimePeriod.all.map((tp) {
          return SimpleDialogOption(
            onPressed: () => Navigator.pop(context, tp.index),
            child: Row(
              children: [
                Text(tp.name,
                    style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(width: 12),
                Text(tp.range,
                    style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          );
        }).toList(),
      ),
    );
    if (hour != null) setState(() => _birthHour = hour * 2);
  }

  Future<void> _handleSubmit() async {
    setState(() => _isLoading = true);
    try {
      final ai = DeepSeekService();
      final userMsg = ZiweiPrompts.chartInputJson(
        year: _birthDate.year,
        month: _birthDate.month,
        day: _birthDate.day,
        hour: _birthHour,
        isLunar: _isLunar,
        gender: _gender.name,
      );

      final json = await ai.chatJson(
        systemPrompt: ZiweiPrompts.calcSystem,
        userMessage: userMsg,
        temperature: 0.5,
        maxTokens: 8192,
      );

      if (mounted && json.isNotEmpty) {
        context.pushNamed(
          RouteNames.ziweiChart,
          pathParameters: {'chartId': 'ai_generated'},
          extra: json,
        );
      }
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
}
