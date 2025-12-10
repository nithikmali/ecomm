import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/dashboard/presentation/pages/dashboard_screen.dart';
import '../shells/admin_shell.dart';
final GlobalKey<NavigatorState> adminShellKey = GlobalKey<NavigatorState>();

final adminRoutes = [
  ShellRoute(
    navigatorKey: adminShellKey,
    builder: (context, state, child) => AdminShell(currentPath: state.uri.toString(),
    child: child),
    routes: [
      GoRoute(path: '/admin/dashboard', builder: (_, __) => DashboardScreen()),
      GoRoute(path: '/admin/products', builder: (_, __) => ProductsScreen()),
    ],
  ),
];
