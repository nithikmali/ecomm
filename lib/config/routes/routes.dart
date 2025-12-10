
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/base/presentation/pages/splash_screen.dart';
import '../../modules/admin/app/router/admin_routes.dart';
import '../../modules/user/app/router/user_routes.dart';


final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

final GoRouter router = GoRouter(
  initialLocation: '/splash',
  debugLogDiagnostics: true,
  routes: [

    /// --- Splash Screen ---
    GoRoute(
      path: '/splash',
      builder: (_, __) => const SplashScreen(),
    ),
    ...userRoutes,
    ...adminRoutes,
  ],
);


