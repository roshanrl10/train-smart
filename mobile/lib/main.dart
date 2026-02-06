import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'core/injection/injection_container.dart';
import 'core/theme/app_theme.dart';
import 'features/dashboard/presentation/pages/dashboard_page.dart';
import 'features/skills/presentation/pages/skill_list_page.dart';
import 'features/skills/presentation/pages/skill_detail_page.dart';
import 'features/analysis/presentation/pages/analysis_page.dart';
import 'features/reels/presentation/pages/reels_page.dart';
import 'features/auth/presentation/pages/login_page.dart';
import 'features/auth/presentation/pages/signup_page.dart';
import 'features/admin/presentation/admin_dashboard.dart';
import 'features/tutor/presentation/tutor_dashboard.dart';

void main() {
  configureDependencies();
  runApp(const TrainSmartApp());
}

final _router = GoRouter(
  initialLocation: '/login',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const DashboardPage(),
    ),
    GoRoute(
      path: '/skills-curriculum',
      builder: (context, state) => const SkillListPage(),
    ),
    GoRoute(
      path: '/skills/:skillId',
      builder: (context, state) {
        final skillId = state.pathParameters['skillId']!;
        return SkillDetailPage(skillId: skillId);
      },
    ),
    GoRoute(
      path: '/analysis',
      builder: (context, state) {
        final skillId = state.extra as String?;
        return AnalysisPage(skillId: skillId);
      },
    ),
    GoRoute(
      path: '/reels',
      builder: (context, state) => const ReelsPage(),
    ),
    GoRoute(
      path: '/login',
      builder: (context, state) => const LoginPage(),
    ),
    GoRoute(
      path: '/signup',
      builder: (context, state) => const SignupPage(),
    ),
    GoRoute(
      path: '/admin',
      builder: (context, state) => const AdminDashboard(),
    ),
    GoRoute(
      path: '/tutor',
      builder: (context, state) => const TutorDashboard(),
    ),
    GoRoute(
      path: '/learner',
      builder: (context, state) => const DashboardPage(), // Default learner view
    ),
  ],
);

class TrainSmartApp extends StatelessWidget {
  const TrainSmartApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Train Smart',
      theme: AppTheme.darkTheme,
      debugShowCheckedModeBanner: false,
      routerConfig: _router,
    );
  }
}
