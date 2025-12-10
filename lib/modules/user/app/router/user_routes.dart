import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_screen.dart';
import '../shells/user_shell.dart';
final GlobalKey<NavigatorState> userShellKey = GlobalKey<NavigatorState>();

final userRoutes = [
  ShellRoute(
    navigatorKey: userShellKey,
    builder: (context, state, child) => UserShell(currentPath: state.uri.toString(),child: child,),
    routes: [
      GoRoute(path: '/home', builder: (_, __) => HomeScreen()),
      GoRoute(path: '/cart', builder: (_, __) => CartScreen()),
      GoRoute(path: '/product', builder: (_, __) => ProductScreen()),

    ],
  ),
];
