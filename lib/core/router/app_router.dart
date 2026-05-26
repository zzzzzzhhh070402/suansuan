import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'route_names.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/chart_hub/presentation/screens/chart_hub_screen.dart';
import '../../features/bazi/presentation/screens/bazi_input_screen.dart';
import '../../features/bazi/presentation/screens/bazi_result_screen.dart';
import '../../features/bazi/presentation/screens/bazi_report_screen.dart';
import '../../features/ziwei/presentation/screens/ziwei_input_screen.dart';
import '../../features/ziwei/presentation/screens/ziwei_chart_screen.dart';
import '../../features/ziwei/presentation/screens/ziwei_palace_detail_screen.dart';
import '../../features/divination/presentation/screens/divination_home_screen.dart';
import '../../features/divination/presentation/screens/liuyao_screen.dart';
import '../../features/divination/presentation/screens/plum_blossom_screen.dart';
import '../../features/divination/presentation/screens/qimen_screen.dart';
import '../../features/tarot/presentation/screens/tarot_home_screen.dart';
import '../../features/tarot/presentation/screens/card_shuffle_screen.dart';
import '../../features/tarot/presentation/screens/spread_result_screen.dart';
import '../../features/profile/presentation/screens/profile_screen.dart';
import '../../features/profile/presentation/screens/history_screen.dart';
import '../../features/profile/presentation/screens/settings_screen.dart';
import '../../features/profile/presentation/screens/membership_screen.dart';
import '../../features/profile/presentation/screens/about_screen.dart';
import '../../features/profile/presentation/screens/edit_profile_screen.dart';
import '../../features/auth/presentation/screens/login_screen.dart';
import '../../features/auth/presentation/screens/register_screen.dart';
import '../../features/auth/presentation/screens/forgot_password_screen.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  initialLocation: '/home',
  // TODO: add auth redirect in Phase 2
  routes: [
    // Auth routes (full screen, no bottom nav)
    GoRoute(
      path: '/login',
      name: RouteNames.login,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, __) => const LoginScreen(),
    ),
    GoRoute(
      path: '/register',
      name: RouteNames.register,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, __) => const RegisterScreen(),
    ),
    GoRoute(
      path: '/forgot-password',
      name: RouteNames.forgotPassword,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, __) => const ForgotPasswordScreen(),
    ),

    // Full-screen routes (hide bottom nav)
    GoRoute(
      path: '/bazi/input',
      name: RouteNames.baziInput,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, __) => const BaziInputScreen(),
    ),
    GoRoute(
      path: '/bazi/result/:chartId',
      name: RouteNames.baziResult,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, state) => BaziResultScreen(
        chartId: state.pathParameters['chartId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/bazi/report/:reportId',
      name: RouteNames.baziReport,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, state) => BaziReportScreen(
        reportId: state.pathParameters['reportId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/ziwei/input',
      name: RouteNames.ziweiInput,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, __) => const ZiweiInputScreen(),
    ),
    GoRoute(
      path: '/ziwei/chart/:chartId',
      name: RouteNames.ziweiChart,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, state) => ZiweiChartScreen(
        chartId: state.pathParameters['chartId'] ?? '',
      ),
    ),
    GoRoute(
      path: '/ziwei/palace/:chartId/:palaceId',
      name: RouteNames.ziweiPalaceDetail,
      parentNavigatorKey: _rootNavigatorKey,
      builder: (_, state) => ZiweiPalaceDetailScreen(
        chartId: state.pathParameters['chartId'] ?? '',
        palaceId: state.pathParameters['palaceId'] ?? '',
      ),
    ),

    // Main shell with bottom nav
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) =>
          _AppShell(navigationShell: navigationShell),
      branches: [
        // Tab 0: 首页
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/home',
            name: RouteNames.home,
            builder: (_, __) => const HomeScreen(),
          ),
        ]),
        // Tab 1: 排盘
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/chart-hub',
            name: RouteNames.chartHub,
            builder: (_, __) => const ChartHubScreen(),
          ),
        ]),
        // Tab 2: 占卜
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/divination',
            name: RouteNames.divination,
            builder: (_, __) => const DivinationHomeScreen(),
            routes: [
              GoRoute(
                path: 'liuyao',
                name: RouteNames.liuyao,
                builder: (_, __) => const LiuyaoScreen(),
              ),
              GoRoute(
                path: 'plum',
                name: RouteNames.plumBlossom,
                builder: (_, __) => const PlumBlossomScreen(),
              ),
              GoRoute(
                path: 'qimen',
                name: RouteNames.qimen,
                builder: (_, __) => const QimenScreen(),
              ),
            ],
          ),
        ]),
        // Tab 3: 塔罗
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/tarot',
            name: RouteNames.tarotHome,
            builder: (_, __) => const TarotHomeScreen(),
            routes: [
              GoRoute(
                path: 'shuffle/:spreadType',
                name: RouteNames.tarotShuffle,
                builder: (_, state) => CardShuffleScreen(
                  spreadType: state.pathParameters['spreadType'] ?? 'single',
                ),
              ),
              GoRoute(
                path: 'result/:readingId',
                name: RouteNames.tarotResult,
                builder: (_, state) => SpreadResultScreen(
                  readingId: state.pathParameters['readingId'] ?? '',
                ),
              ),
            ],
          ),
        ]),
        // Tab 4: 我的
        StatefulShellBranch(routes: [
          GoRoute(
            path: '/profile',
            name: RouteNames.profile,
            builder: (_, __) => const ProfileScreen(),
            routes: [
              GoRoute(
                path: 'history/:type',
                name: RouteNames.history,
                builder: (_, state) => HistoryScreen(
                  type: state.pathParameters['type'] ?? 'all',
                ),
              ),
              GoRoute(
                path: 'settings',
                name: RouteNames.settings,
                builder: (_, __) => const SettingsScreen(),
              ),
              GoRoute(
                path: 'membership',
                name: RouteNames.membership,
                builder: (_, __) => const MembershipScreen(),
              ),
              GoRoute(
                path: 'about',
                name: RouteNames.about,
                builder: (_, __) => const AboutScreen(),
              ),
              GoRoute(
                path: 'edit',
                name: RouteNames.editProfile,
                builder: (_, __) => const EditProfileScreen(),
              ),
            ],
          ),
        ]),
      ],
    ),
  ],
);

class _AppShell extends StatelessWidget {
  const _AppShell({required this.navigationShell});

  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: navigationShell.currentIndex,
        onTap: (index) => navigationShell.goBranch(
          index,
          initialLocation: index == navigationShell.currentIndex,
        ),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: '首页',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore_outlined),
            activeIcon: Icon(Icons.explore),
            label: '排盘',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_awesome_outlined),
            activeIcon: Icon(Icons.auto_awesome),
            label: '占卜',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.style_outlined),
            activeIcon: Icon(Icons.style),
            label: '塔罗',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: '我的',
          ),
        ],
      ),
    );
  }
}
