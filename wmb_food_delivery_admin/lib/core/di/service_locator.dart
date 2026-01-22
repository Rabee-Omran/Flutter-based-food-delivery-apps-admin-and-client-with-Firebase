import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/menus/data/datasources/menus_remote_data_source.dart';
import '../../features/menus/data/datasources/menus_remote_data_source_impl.dart';
import '../../features/menus/data/repositories/menus_repository_impl.dart';
import '../../features/menus/domain/repositories/menus_repository.dart';
import '../../features/menus/domain/usecases/add_menu_item_usecase.dart';
import '../../features/menus/domain/usecases/delete_menu_item_usecase.dart';
import '../../features/menus/domain/usecases/get_menu_by_restaurant_usecase.dart';
import '../../features/menus/domain/usecases/update_menu_item_usecase.dart';
import '../../features/menus/presentation/bloc/menus_bloc.dart';
import '../../features/orders/data/datasources/orders_remote_data_source.dart';
import '../../features/orders/data/datasources/orders_remote_data_source_impl.dart';
import '../../features/orders/data/repositories/orders_repository_impl.dart';
import '../../features/orders/domain/repositories/orders_repository.dart';
import '../../features/orders/domain/usecases/assign_driver_usecase.dart';
import '../../features/orders/domain/usecases/get_order_items_usecase.dart';
import '../../features/orders/domain/usecases/get_orders_usecase.dart';
import '../../features/orders/domain/usecases/update_delivery_status_usecase.dart';
import '../../features/orders/domain/usecases/update_driver_location_usecase.dart';
import '../../features/orders/domain/usecases/update_eta_usecase.dart';
import '../../features/orders/domain/usecases/update_order_status_usecase.dart';
import '../../features/orders/domain/usecases/watch_orders_usecase.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';
import '../../features/restaurants/data/datasources/restaurants_remote_data_source.dart';
import '../../features/restaurants/data/datasources/restaurants_remote_data_source_impl.dart';
import '../../features/restaurants/data/repositories/restaurants_repository_impl.dart';
import '../../features/restaurants/domain/repositories/restaurants_repository.dart';
import '../../features/restaurants/domain/usecases/add_restaurant_usecase.dart';
import '../../features/restaurants/domain/usecases/delete_restaurant_usecase.dart';
import '../../features/restaurants/domain/usecases/get_restaurant_by_id_usecase.dart';
import '../../features/restaurants/domain/usecases/get_restaurants_usecase.dart';
import '../../features/restaurants/domain/usecases/update_restaurant_usecase.dart';
import '../../features/restaurants/presentation/bloc/restaurants_bloc.dart';
import '../../features/reviews/data/datasources/reviews_remote_data_source.dart';
import '../../features/reviews/data/datasources/reviews_remote_data_source_impl.dart';
import '../../features/reviews/data/repositories/reviews_repository_impl.dart';
import '../../features/reviews/domain/repositories/reviews_repository.dart';
import '../../features/reviews/domain/usecases/delete_review_usecase.dart';
import '../../features/reviews/domain/usecases/get_restaurant_reviews_usecase.dart';
import '../utils/connectivity_checker.dart';
import '../utils/session_manager.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  _initRestaurants();
  _initMenus();
  _initOrders();
  _initReviews();
  await _initCore();
}

void _initRestaurants() {
  sl.registerLazySingleton<RestaurantsRemoteDataSource>(
    () => RestaurantsRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<RestaurantsRepository>(
    () => RestaurantsRepositoryImpl(sl<RestaurantsRemoteDataSource>()),
  );

  sl.registerLazySingleton(
    () => GetRestaurantsUseCase(sl<RestaurantsRepository>()),
  );
  sl.registerLazySingleton(
    () => GetRestaurantByIdUseCase(sl<RestaurantsRepository>()),
  );
  sl.registerLazySingleton(
    () => AddRestaurantUseCase(sl<RestaurantsRepository>()),
  );
  sl.registerLazySingleton(
    () => UpdateRestaurantUseCase(sl<RestaurantsRepository>()),
  );
  sl.registerLazySingleton(
    () => DeleteRestaurantUseCase(sl<RestaurantsRepository>()),
  );

  sl.registerFactory(
    () => RestaurantsBloc(
      getRestaurantsUseCase: sl<GetRestaurantsUseCase>(),
      getRestaurantByIdUseCase: sl<GetRestaurantByIdUseCase>(),
      addRestaurantUseCase: sl<AddRestaurantUseCase>(),
      updateRestaurantUseCase: sl<UpdateRestaurantUseCase>(),
      deleteRestaurantUseCase: sl<DeleteRestaurantUseCase>(),
    ),
  );
}

void _initMenus() {
  sl.registerLazySingleton<MenusRemoteDataSource>(
    () => MenusRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<MenusRepository>(
    () => MenusRepositoryImpl(sl<MenusRemoteDataSource>()),
  );

  sl.registerLazySingleton(
    () => GetMenuByRestaurantUseCase(sl<MenusRepository>()),
  );
  sl.registerLazySingleton(() => AddMenuItemUseCase(sl<MenusRepository>()));
  sl.registerLazySingleton(() => UpdateMenuItemUseCase(sl<MenusRepository>()));
  sl.registerLazySingleton(() => DeleteMenuItemUseCase(sl<MenusRepository>()));

  sl.registerFactory(
    () => MenusBloc(
      getMenuByRestaurantUseCase: sl<GetMenuByRestaurantUseCase>(),
      addMenuItemUseCase: sl<AddMenuItemUseCase>(),
      updateMenuItemUseCase: sl<UpdateMenuItemUseCase>(),
      deleteMenuItemUseCase: sl<DeleteMenuItemUseCase>(),
    ),
  );
}

void _initOrders() {
  sl.registerLazySingleton<OrdersRemoteDataSource>(
    () => OrdersRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<OrdersRepository>(
    () => OrdersRepositoryImpl(sl<OrdersRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => GetOrdersUseCase(sl<OrdersRepository>()));
  sl.registerLazySingleton(() => GetOrderItemsUseCase(sl<OrdersRepository>()));
  sl.registerLazySingleton(
    () => UpdateOrderStatusUseCase(sl<OrdersRepository>()),
  );
  sl.registerLazySingleton(() => WatchOrdersUseCase(sl<OrdersRepository>()));
  sl.registerLazySingleton(
    () => UpdateDeliveryStatusUseCase(sl<OrdersRepository>()),
  );
  sl.registerLazySingleton(() => AssignDriverUseCase(sl<OrdersRepository>()));
  sl.registerLazySingleton(
    () => UpdateDriverLocationUseCase(sl<OrdersRepository>()),
  );
  sl.registerLazySingleton(() => UpdateETAUseCase(sl<OrdersRepository>()));

  sl.registerFactory(
    () => OrdersBloc(
      getOrdersUseCase: sl<GetOrdersUseCase>(),
      getOrderItemsUseCase: sl<GetOrderItemsUseCase>(),
      watchOrdersUseCase: sl<WatchOrdersUseCase>(),
      updateOrderStatusUseCase: sl<UpdateOrderStatusUseCase>(),
      updateDeliveryStatusUseCase: sl<UpdateDeliveryStatusUseCase>(),
      assignDriverUseCase: sl<AssignDriverUseCase>(),
      updateDriverLocationUseCase: sl<UpdateDriverLocationUseCase>(),
      updateETAUseCase: sl<UpdateETAUseCase>(),
    ),
  );
}

void _initReviews() {
  sl.registerLazySingleton<ReviewsRemoteDataSource>(
    () => ReviewsRemoteDataSourceImpl(sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<ReviewsRepository>(
    () => ReviewsRepositoryImpl(sl<ReviewsRemoteDataSource>()),
  );

  sl.registerLazySingleton(
    () => GetRestaurantReviewsUseCase(sl<ReviewsRepository>()),
  );

  sl.registerLazySingleton(() => DeleteReviewUseCase(sl<ReviewsRepository>()));
}

Future<void> _initCore() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerSingleton<SharedPreferences>(sharedPreferences);

  sl.registerLazySingleton<FirebaseAuth>(() => FirebaseAuth.instance);
  sl.registerLazySingleton<FirebaseFirestore>(() => FirebaseFirestore.instance);

  sl.registerLazySingleton<InternetConnectionChecker>(
    () => InternetConnectionChecker.instance,
  );

  sl.registerLazySingleton<SessionManager>(
    () => SessionManager(sl<SharedPreferences>()),
  );

  sl.registerLazySingleton<ConnectivityChecker>(
    () => ConnectivityChecker(sl<InternetConnectionChecker>()),
  );
}
