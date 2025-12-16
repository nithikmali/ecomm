import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_screen.dart';
import '../shells/user_shell.dart';

class UserRoutes {
  static const String home = 'home';
  static const String cart = 'cart';
  static const String product = 'product';
}


class UserRouter {
  static final GlobalKey<NavigatorState> _homeNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'homeNav');
  static final GlobalKey<NavigatorState> _cartNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'cartNav');
  static final GlobalKey<NavigatorState> _productNavigatorKey =
  GlobalKey<NavigatorState>(debugLabel: 'productNav');

  static List<RouteBase> get routes => [
    StatefulShellRoute.indexedStack(
      builder: (context, state, navigationShell) {
        return UserShell(navigationShell: navigationShell);
      },
      branches: [
        // Home Branch
        StatefulShellBranch(
          navigatorKey: _homeNavigatorKey,
          routes: [
            GoRoute(
              path: '/home',
              name: UserRoutes.home,
              pageBuilder: (context, state) => NoTransitionPage(
                child: HomeScreen(),
              ),
              routes: [
                // Nested routes maintain the bottom nav/rail
                GoRoute(
                  path: 'details/:id',
                  name: 'home-details',
                  builder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return Scaffold(
                      appBar: AppBar(title: Text('Home Details $id')),
                      body: Center(child: Text('Details for $id')),
                    );
                  },
                ),
              ],
            ),
          ],
        ),
        // Cart Branch
        StatefulShellBranch(
          navigatorKey: _cartNavigatorKey,
          routes: [
            GoRoute(
              path: '/cart',
              name: UserRoutes.cart,
              pageBuilder: (context, state) => NoTransitionPage(
                child: CartScreen(),
              ),
              routes: [
                // Example nested route
                GoRoute(
                  path: 'checkout',
                  name: 'cart-checkout',
                  builder: (context, state) => Scaffold(
                    appBar: AppBar(title: const Text('Checkout')),
                    body: const Center(child: Text('Checkout Page')),
                  ),
                ),
              ],
            ),
          ],
        ),
        // Product Branch
        StatefulShellBranch(
          navigatorKey: _productNavigatorKey,
          routes: [
            GoRoute(
              path: '/product',
              name: UserRoutes.product,
              pageBuilder: (context, state) => NoTransitionPage(
                child: ProductScreen(),
              ),
              routes: [
                // Example nested route
                GoRoute(
                  path: ':id',
                  name: 'product-details',
                  builder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return Scaffold(
                      appBar: AppBar(title: Text('Product $id')),
                      body: Center(child: Text('Product details for $id')),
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