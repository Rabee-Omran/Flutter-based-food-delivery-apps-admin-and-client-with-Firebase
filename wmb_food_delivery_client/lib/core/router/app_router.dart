import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/register_page.dart';
import '../../features/cart/presentation/pages/cart_page.dart';
import '../../features/cart/presentation/pages/checkout_page.dart';
import '../../features/cart/presentation/pages/order_success_page.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';
import '../../features/orders/presentation/pages/orders_page.dart';
import '../../features/profile/presentation/pages/profile_page.dart';
import '../../features/restaurants/domain/entities/restaurant.dart';
import '../../features/restaurants/presentation/bloc/restaurants_bloc.dart';
import '../../features/restaurants/presentation/pages/restaurant_details_page.dart';
import '../../features/restaurants/presentation/pages/restaurants_list_page.dart';
import '../../features/reviews/presentation/pages/review_page.dart';
import '../../features/tracking/presentation/bloc/tracking_bloc.dart';
import '../../features/tracking/presentation/bloc/tracking_event.dart';
import '../../features/tracking/presentation/pages/order_tracking_page.dart';
import '../di/service_locator.dart';
import '../utils/session_manager.dart';
import '../widgets/main_shell.dart';
import 'routes.dart';

class AppRouter {
  AppRouter._();

  static final _rootNavigatorKey = GlobalKey<NavigatorState>();
  static final _restaurantsNavigatorKey = GlobalKey<NavigatorState>();
  static final _cartNavigatorKey = GlobalKey<NavigatorState>();
  static final _ordersNavigatorKey = GlobalKey<NavigatorState>();
  static final _profileNavigatorKey = GlobalKey<NavigatorState>();

  static final GoRouter router = GoRouter(
    navigatorKey: _rootNavigatorKey,
    initialLocation: Routes.restaurants,
    redirect: (context, state) {
      final sessionManager = sl<SessionManager>();
      final isLoggedIn = sessionManager.isUserLoggedIn();
      final isOnAuthPage =
          state.matchedLocation == Routes.login ||
          state.matchedLocation == Routes.register;

      if (isLoggedIn && isOnAuthPage) {
        return Routes.restaurants;
      }

      if (!isLoggedIn && !isOnAuthPage) {
        return Routes.login;
      }

      return null;
    },
    routes: [
      GoRoute(
        path: Routes.login,
        builder: (context, state) => const LoginPage(),
      ),
      GoRoute(
        path: Routes.register,
        builder: (context, state) => const RegisterPage(),
      ),
      GoRoute(
        path: Routes.orderSuccess,
        builder: (context, state) {
          final orderId = state.uri.queryParameters['orderId'];
          return OrderSuccessPage(orderId: orderId);
        },
      ),
      GoRoute(
        path: Routes.orderTracking,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final orderId = state.pathParameters['id']!;
          return BlocProvider(
            create: (context) =>
                sl<TrackingBloc>()..add(TrackingStarted(orderId)),
            child: OrderTrackingPage(orderId: orderId),
          );
        },
      ),
      GoRoute(
        path: Routes.orderReview,
        parentNavigatorKey: _rootNavigatorKey,
        builder: (context, state) {
          final orderId = state.pathParameters['id']!;
          final extra = state.extra as Map<String, String>;
          return ReviewPage(
            orderId: orderId,
            restaurantId: extra['restaurantId']!,
            restaurantName: extra['restaurantName']!,
          );
        },
      ),
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            navigatorKey: _restaurantsNavigatorKey,
            routes: [
              GoRoute(
                path: Routes.restaurants,
                builder: (context, state) => BlocProvider(
                  create: (context) => sl<RestaurantsBloc>(),
                  child: const RestaurantsListPage(),
                ),
                routes: [
                  GoRoute(
                    path: Routes.restaurantDetails,
                    builder: (context, state) {
                      final restaurant = state.extra as Restaurant;
                      return RestaurantDetailsPage(restaurant: restaurant);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _cartNavigatorKey,
            routes: [
              GoRoute(
                path: Routes.cart,
                builder: (context, state) => const CartPage(),
                routes: [
                  GoRoute(
                    path: 'checkout',
                    parentNavigatorKey: _rootNavigatorKey,
                    builder: (context, state) => const CheckoutPage(),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _ordersNavigatorKey,
            routes: [
              GoRoute(
                path: Routes.orders,
                builder: (context, state) => BlocProvider(
                  create: (context) => sl<OrdersBloc>(),
                  child: OrdersPage(sessionManager: sl<SessionManager>()),
                ),
              ),
            ],
          ),
          StatefulShellBranch(
            navigatorKey: _profileNavigatorKey,
            routes: [
              GoRoute(
                path: Routes.profile,
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
