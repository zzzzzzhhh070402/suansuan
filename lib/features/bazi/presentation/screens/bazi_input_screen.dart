import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../../../../core/theme/app_spacing.dart';
import '../../../../core/constants/time_periods.dart';
import '../../../../core/ai/deepseek_service.dart';
import '../../../../core/ai/prompts/bazi_prompts.dart';
import '../../../../shared/widgets/app_card.dart';
import '../../../../shared/widgets/app_button.dart';
import '../../../../shared/widgets/app_text_field.dart';
import '../../../../shared/widgets/location_picker.dart';
import '../../data/models/gender.dart';

class BaziInputScreen extends StatefulWidget {
  const BaziInputScreen({super.key});

  @override
  State<BaziInputScreen> createState() => _BaziInputScreenState();
}

class _BaziInputScreenState extends State<BaziInputScreen> {
  bool _isLunar = false;
  DateTime _birthDate = DateTime(1990, 1, 1);
  int _birthHour = 0;
  Gender _gender = Gender.male;
  final _nameController = TextEditingController();
  String? _province;
  String? _city;
  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final currentPeriod = TimePeriod.fromHour(_birthHour);

    return Scaffold(
      appBar: AppBar(
        title: const Text('八字排盘'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: '排盘记录',
            onPressed: () => context.pushNamed(
              RouteNames.history,
              pathParameters: {'type': 'bazi'},
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.screenPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Calendar type toggle
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('日历类型', style: _labelStyle(theme)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _segmentedButton(
                          '公历',
                          !_isLunar,
                          () => setState(() => _isLunar = false),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _segmentedButton(
                          '农历',
                          _isLunar,
                          () => setState(() => _isLunar = true),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Birth date
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('出生日期', style: _labelStyle(theme)),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _pickDate,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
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
            // Birth time
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('出生时辰', style: _labelStyle(theme)),
                  const SizedBox(height: 4),
                  Text(
                    '决定时柱，影响大运顺逆',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _pickTime,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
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
                          Icon(
                            Icons.chevron_right,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Gender
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('性别', style: _labelStyle(theme)),
                  const SizedBox(height: 4),
                  Text(
                    '决定大运顺逆',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _segmentedButton(
                          '男',
                          _gender == Gender.male,
                          () => setState(() => _gender = Gender.male),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _segmentedButton(
                          '女',
                          _gender == Gender.female,
                          () => setState(() => _gender = Gender.female),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Birth place
            AppCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('出生地点', style: _labelStyle(theme)),
                  const SizedBox(height: 4),
                  Text(
                    '用于计算真太阳时',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: theme.colorScheme.onSurface
                          .withValues(alpha: 0.4),
                    ),
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: _pickLocation,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.surfaceContainerHighest
                            .withValues(alpha: 0.3),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _province != null
                                  ? '$_province $_city'
                                  : '请选择省市',
                              style: theme.textTheme.bodyLarge?.copyWith(
                                color: _province != null
                                    ? null
                                    : theme.colorScheme.onSurface
                                        .withValues(alpha: 0.3),
                              ),
                            ),
                          ),
                          Icon(
                            Icons.chevron_right,
                            color: theme.colorScheme.onSurface
                                .withValues(alpha: 0.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            // Name
            AppCard(
              child: AppTextField(
                label: '姓名（选填）',
                hint: '输入姓名，方便记录查找',
                controller: _nameController,
                prefixIcon: const Icon(Icons.person_outline),
              ),
            ),
            const SizedBox(height: AppSpacing.xxxl),
            // Submit
            AppButton.primary(
              label: '开始排盘',
              loading: _isLoading,
              onPressed: _isLoading ? null : _handleSubmit,
            ),
            const SizedBox(height: AppSpacing.lg),
            Center(
              child: Text(
                '内容仅供传统文化交流，不作为人生决策依据。',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurface.withValues(alpha: 0.35),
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
                  color: theme.colorScheme.primary.withValues(alpha: 0.3))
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

  TextStyle _labelStyle(ThemeData theme) =>
      theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w600) ??
      const TextStyle();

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
          final isSel =
              tp.index == TimePeriod.fromHour(_birthHour).index;
          return SimpleDialogOption(
            onPressed: () => Navigator.pop(context, tp.index),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: isSel
                  ? BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(8),
                    )
                  : null,
              child: Row(
                children: [
                  Text(tp.name,
                      style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: isSel
                              ? Theme.of(context).colorScheme.primary
                              : null)),
                  const SizedBox(width: 12),
                  Text(tp.range,
                      style: Theme.of(context).textTheme.bodySmall),
                ],
              ),
            ),
          );
        }).toList(),
      ),
    );
    if (hour != null) setState(() => _birthHour = hour * 2);
  }

  Future<void> _pickLocation() async {
    final result = await showLocationPickerDialog(
      context,
      currentProvince: _province,
      currentCity: _city,
    );
    if (result != null) {
      final parts = result.split(' ');
      if (parts.length == 2) {
        setState(() {
          _province = parts[0];
          _city = parts[1];
        });
      }
    }
  }

  Future<void> _handleSubmit() async {
    setState(() => _isLoading = true);
    try {
      final ai = DeepSeekService();
      final userMsg = BaziPrompts.chartInputJson(
        year: _birthDate.year,
        month: _birthDate.month,
        day: _birthDate.day,
        hour: _birthHour,
        isLunar: _isLunar,
        gender: _gender.name,
        province: _province,
        city: _city,
      );

      final json = await ai.chatJson(
        systemPrompt: BaziPrompts.calcSystem,
        userMessage: userMsg,
        temperature: 0.5,
      );

      if (mounted && json.isNotEmpty) {
        // Store the raw JSON and let result screen parse it
        context.pushNamed(
          RouteNames.baziResult,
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
