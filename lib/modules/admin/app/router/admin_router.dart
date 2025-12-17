import 'package:ecomm/modules/admin/features/product/domain/entity/admin_product_entity.dart';
import 'package:ecomm/modules/admin/features/product/domain/usecases/admin_product_use_cases.dart';
import 'package:ecomm/modules/admin/features/product/presentation/bloc/admin_product_bloc.dart';
import 'package:ecomm/modules/admin/features/product/presentation/pages/admin_add_product_screen.dart';
import 'package:ecomm/modules/admin/features/product/presentation/pages/admin_product_screen.dart';
import 'package:ecomm/services/session_manager.dart';
import 'package:ecomm/utils/network/network_api_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../utils/di/service_locator.dart';
import '../../features/dashboard/presentation/pages/dashboard_screen.dart';
import '../../features/product/presentation/pages/admin_edit_product_screen.dart';
import '../shells/admin_shell.dart';

class AdminRouter {
  static final GlobalKey<NavigatorState> _dashboardNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'dashboardNav');
  static final GlobalKey<NavigatorState> _productsNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'productsNav');
  static final GlobalKey<NavigatorState> _usersNavigatorKey = GlobalKey<NavigatorState>(debugLabel: 'usersNav');

  static List<RouteBase> get routes => [
    GoRoute(
      path: '/admin',
      redirect: (context, state) => '/admin/dashboard',
    ),

    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        // Web-only check
        if (!kIsWeb) {
          return const Scaffold(
            body: Center(
              child: Text('Admin panel is only available on web'),
            ),
          );
        }
        return AdminShell(navigationShell: navigationShell);
      },
      branches: [
        // Dashboard Branch
        StatefulShellBranch(
          navigatorKey: _dashboardNavigatorKey,
          routes: [
            GoRoute(
              path: '/admin/dashboard',
              name: AdminRoutes.dashboard,
              pageBuilder: (context, state) => NoTransitionPage(
                child: DashboardScreen(),
              ),
              routes: [
                // Example nested route
                GoRoute(
                  path: 'analytics',
                  name: 'dashboard-analytics',
                  builder: (context, state) => Scaffold(
                    appBar: AppBar(title: const Text('Analytics')),
                    body: const Center(child: Text('Analytics Details')),
                  ),
                ),
              ],
            ),
          ],
        ),
        // Products Branch
        StatefulShellBranch(
          navigatorKey: _productsNavigatorKey,
          routes: [
            ShellRoute(
              builder: (context, state, child) {
                return BlocProvider(
                  // Replace 'AdminProductBloc' with your actual Bloc class name
                  create: (context) => AdminProductBloc(
                    // If your Bloc requires a repository, inject it here
                   adminProductUseCases: sl<AdminProductUseCases>(), sessionManager: sl<SessionManager>(), api: sl<NetworkServicesApi>(),
                  ),
                  child: child, // This ensures all nested routes can access the Bloc
                );
              },
              routes: [
                GoRoute(
                  path: '/admin/products',
                  name: AdminRoutes.products,
                  pageBuilder: (context, state) => const NoTransitionPage(
                    child: AdminProductScreen(),
                  ),
                  routes: [
                    GoRoute(
                      path: 'edit/:id',
                      name: AdminRoutes.editProduct,
                      builder: (context, state) {
                        final data = GoRouterState.of(context).extra as Map<String, dynamic>;
                        final product = data['product'] as AdminProductEntity;
                        return AdminEditProductScreen(product: product);
                      },
                    ),
                    GoRoute(
                      path: 'create',
                      name:  AdminRoutes.addProduct,
                      builder: (context, state) {

                        return AdminAddProductScreen();
                      },
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),
        // Users Branch
        StatefulShellBranch(
          navigatorKey: _usersNavigatorKey,
          routes: [
            GoRoute(
              path: '/admin/users',
              name: AdminRoutes.users,
              pageBuilder: (context, state) => NoTransitionPage(
                child: UsersScreen(),
              ),
              routes: [
                // Example nested route
                GoRoute(
                  path: 'edit/:id',
                  name: 'user-edit',
                  builder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return Scaffold(
                      appBar: AppBar(title: Text('Edit Product $id')),
                      body: Center(child: Text('Editing product $id')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
      ],
    ),
  ];
}

class AdminRoutes {
  static const String dashboard = 'admin-dashboard';
  static const String users = 'admin-users';
  static const String products = 'admin-products';
  static const String addProduct = 'admin-create-products';
  static const String editProduct = 'admin-edit-products';
}