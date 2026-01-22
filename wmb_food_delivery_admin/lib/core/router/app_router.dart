import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../features/home/presentation/pages/home_page.dart';
import '../../features/menus/domain/entities/menu_item.dart';
import '../../features/menus/presentation/bloc/menus_bloc.dart';
import '../../features/menus/presentation/pages/menu_item_form_page.dart';
import '../../features/menus/presentation/pages/menu_item_list_page.dart';
import '../../features/orders/domain/entities/order.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';
import '../../features/orders/presentation/pages/order_details_page.dart';
import '../../features/orders/presentation/pages/orders_list_page.dart';
import '../../features/restaurants/domain/entities/restaurant.dart';
import '../../features/restaurants/presentation/bloc/restaurants_bloc.dart';
import '../../features/restaurants/presentation/pages/restaurant_details_page.dart';
import '../../features/restaurants/presentation/pages/restaurant_form_page.dart';
import '../../features/restaurants/presentation/pages/restaurants_list_page.dart';
import '../di/service_locator.dart';
import 'routes.dart';

class AppRouter {
  AppRouter._();

  static final GoRouter router = GoRouter(
    initialLocation: Routes.home,
    routes: [
      GoRoute(path: Routes.home, builder: (context, state) => const HomePage()),
      GoRoute(
        path: Routes.restaurants,
        builder: (context, state) => BlocProvider(
          create: (context) => sl<RestaurantsBloc>(),
          child: const RestaurantsListPage(),
        ),
        routes: [
          GoRoute(
            path: 'add',
            builder: (context, state) => BlocProvider(
              create: (context) => sl<RestaurantsBloc>(),
              child: const RestaurantFormPage(),
            ),
          ),
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final restaurant = state.extra as Restaurant;
              return BlocProvider(
                create: (context) => sl<RestaurantsBloc>(),
                child: RestaurantDetailsPage(restaurant: restaurant),
              );
            },
            routes: [
              GoRoute(
                path: 'edit',
                builder: (context, state) {
                  final restaurant = state.extra as Restaurant;
                  return BlocProvider(
                    create: (context) => sl<RestaurantsBloc>(),
                    child: RestaurantFormPage(restaurant: restaurant),
                  );
                },
              ),
              GoRoute(
                path: 'menu',
                builder: (context, state) {
                  final extra = state.extra as Map<String, dynamic>?;
                  return BlocProvider(
                    create: (context) => sl<MenusBloc>(),
                    child: MenuItemListPage(
                      restaurantId: state.pathParameters['id']!,
                      restaurantName: extra?['name'] ?? '',
                    ),
                  );
                },
                routes: [
                  GoRoute(
                    path: 'add',
                    builder: (context, state) => BlocProvider(
                      create: (context) => sl<MenusBloc>(),
                      child: MenuItemFormPage(
                        restaurantId: state.pathParameters['id']!,
                      ),
                    ),
                  ),
                  GoRoute(
                    path: 'edit/:itemId',
                    builder: (context, state) {
                      final extra = state.extra as Map<String, dynamic>;
                      return BlocProvider(
                        create: (context) => sl<MenusBloc>(),
                        child: MenuItemFormPage(
                          restaurantId: state.pathParameters['id']!,
                          menuItem: extra['item'] as MenuItem,
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/orders',
        builder: (context, state) => BlocProvider(
          create: (context) => sl<OrdersBloc>(),
          child: const OrdersListPage(),
        ),
        routes: [
          GoRoute(
            path: ':id',
            builder: (context, state) {
              final order = state.extra as OrderEntity;
              return BlocProvider(
                create: (context) => sl<OrdersBloc>(),
                child: OrderDetailsPage(order: order),
              );
            },
          ),
        ],
      ),
    ],
  );
}
