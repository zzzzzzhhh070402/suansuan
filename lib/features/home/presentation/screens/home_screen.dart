import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import '../widgets/greeting_header.dart';
import '../widgets/quick_access_grid.dart';
import '../widgets/today_bazi_card.dart';
import '../widgets/daily_tip_card.dart';
import '../widgets/recent_history_section.dart';
import '../../../../core/theme/app_spacing.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(child: SizedBox(height: 4)),
        const SliverToBoxAdapter(child: GreetingHeader()),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
        const SliverToBoxAdapter(child: TodayBaziCard()),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.screenPadding,
            ),
            child: Row(
              children: [
                Text(
                  '命理工具',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const Spacer(),
                GestureDetector(
                  onTap: () => context.pushNamed(RouteNames.chartHub),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '全部',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: Theme.of(context).colorScheme.primary,
                            ),
                      ),
                      const SizedBox(width: 4),
                      Icon(
                        Icons.chevron_right,
                        size: 16,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 12)),
        const SliverToBoxAdapter(child: QuickAccessGrid()),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
        const SliverToBoxAdapter(child: DailyTipCard()),
        const SliverToBoxAdapter(child: SizedBox(height: AppSpacing.sectionGap)),
        const SliverToBoxAdapter(child: RecentHistorySection()),
        const SliverToBoxAdapter(child: SizedBox(height: 32)),
      ],
    );
  }
}
