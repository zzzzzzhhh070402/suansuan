import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/router/route_names.dart';
import 'quick_access_card.dart';

class QuickAccessGrid extends StatelessWidget {
  const QuickAccessGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: GridView.count(
        crossAxisCount: 2,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.4,
        children: [
          QuickAccessCard(
            title: '八字排盘',
            subtitle: '四柱命理分析',
            icon: Icons.calendar_month_outlined,
            onTap: () => context.pushNamed(RouteNames.baziInput),
          ),
          QuickAccessCard(
            title: '紫微斗数',
            subtitle: '十二宫详解',
            icon: Icons.nightlight_round,
            onTap: () => context.pushNamed(RouteNames.ziweiInput),
          ),
          QuickAccessCard(
            title: '占卜预测',
            subtitle: '六爻·梅花·奇门',
            icon: Icons.auto_awesome_outlined,
            onTap: () => context.pushNamed(RouteNames.divination),
          ),
          QuickAccessCard(
            title: '塔罗占卜',
            subtitle: '78张牌解读',
            icon: Icons.style_outlined,
            onTap: () => context.pushNamed(RouteNames.tarotHome),
          ),
        ],
      ),
    );
  }
}
