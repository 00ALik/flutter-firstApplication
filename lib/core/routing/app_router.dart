import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/app_scaffold.dart';
import '../../features/home/home_page.dart';
import '../../features/products/products_page.dart';
import '../../features/products/product_details_page.dart';
import '../../features/profile/profile_page.dart';
import 'route_names.dart';

final appRouter = GoRouter(
  initialLocation: RoutePaths.home,
  routes: [
    // ✅ أفضل تبويبات مع حفظ الحالة
    StatefulShellRoute.indexedStack(
      builder: (context, state, shell) => AppScaffold(navigationShell: shell),
      branches: [
        // تبويب 0: Home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.home,
              name: RouteNames.home,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: HomePage()),
            ),
          ],
        ),

        // تبويب 1: Products + تفاصيل
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.products,
              name: RouteNames.products,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: ProductsPage()),
              routes: [
                GoRoute(
                  path: RoutePaths.productDetails, // /products/:id
                  name: RouteNames.productDetails,
                  pageBuilder: (context, state) {
                    final id = state.pathParameters['id']!;
                    return MaterialPage(
                      child: ProductDetailsPage(productId: id),
                    );
                  },
                ),
              ],
            ),
          ],
        ),

        // تبويب 2: Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: RoutePaths.profile,
              name: RouteNames.profile,
              pageBuilder: (context, state) =>
                  const MaterialPage(child: ProfilePage()),
            ),
          ],
        ),
      ],
    ),
  ],
);