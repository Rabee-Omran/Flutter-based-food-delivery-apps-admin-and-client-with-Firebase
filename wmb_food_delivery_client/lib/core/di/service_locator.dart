import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get_it/get_it.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../features/auth/data/datasources/auth_remote_data_source.dart';
import '../../features/auth/data/datasources/auth_remote_data_source_impl.dart';
import '../../features/auth/data/repositories/auth_repository_impl.dart';
import '../../features/auth/domain/repositories/auth_repository.dart';
import '../../features/auth/domain/usecases/check_auth_status_usecase.dart';
import '../../features/auth/domain/usecases/login_usecase.dart';
import '../../features/auth/domain/usecases/logout_usecase.dart';
import '../../features/auth/domain/usecases/register_usecase.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/cart/data/datasources/cart_remote_data_source.dart';
import '../../features/cart/data/datasources/cart_remote_data_source_impl.dart';
import '../../features/cart/data/repositories/cart_repository_impl.dart';
import '../../features/cart/domain/repositories/cart_repository.dart';
import '../../features/cart/domain/usecases/place_order_usecase.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';
import '../../features/menus/data/datasources/menus_remote_data_source.dart';
import '../../features/menus/data/datasources/menus_remote_data_source_impl.dart';
import '../../features/menus/data/repositories/menus_repository_impl.dart';
import '../../features/menus/domain/repositories/menus_repository.dart';
import '../../features/menus/domain/usecases/get_menu_by_restaurant_usecase.dart';
import '../../features/menus/presentation/bloc/menu_bloc.dart';
import '../../features/orders/data/datasources/orders_remote_data_source.dart';
import '../../features/orders/data/datasources/orders_remote_data_source_impl.dart';
import '../../features/orders/data/repositories/orders_repository_impl.dart';
import '../../features/orders/domain/repositories/orders_repository.dart';
import '../../features/orders/domain/usecases/get_user_orders_usecase.dart';
import '../../features/orders/domain/usecases/watch_user_orders_usecase.dart';
import '../../features/orders/presentation/bloc/orders_bloc.dart';
import '../../features/profile/data/datasources/profile_remote_data_source.dart';
import '../../features/profile/data/datasources/profile_remote_data_source_impl.dart';
import '../../features/profile/data/repositories/profile_repository_impl.dart';
import '../../features/profile/domain/repositories/profile_repository.dart';
import '../../features/profile/domain/usecases/update_profile_usecase.dart';
import '../../features/profile/presentation/bloc/profile_bloc.dart';
import '../../features/restaurants/data/datasources/restaurants_remote_data_source.dart';
import '../../features/restaurants/data/datasources/restaurants_remote_data_source_impl.dart';
import '../../features/restaurants/data/repositories/restaurants_repository_impl.dart';
import '../../features/restaurants/domain/repositories/restaurants_repository.dart';
import '../../features/restaurants/domain/usecases/get_restaurant_by_id_usecase.dart';
import '../../features/restaurants/domain/usecases/get_restaurants_usecase.dart';
import '../../features/restaurants/presentation/bloc/restaurants_bloc.dart';
import '../../features/reviews/data/datasources/reviews_remote_data_source.dart';
import '../../features/reviews/data/datasources/reviews_remote_data_source_impl.dart';
import '../../features/reviews/data/repositories/reviews_repository_impl.dart';
import '../../features/reviews/domain/repositories/reviews_repository.dart';
import '../../features/reviews/domain/usecases/delete_review_usecase.dart';
import '../../features/reviews/domain/usecases/get_restaurant_reviews_usecase.dart';
import '../../features/reviews/domain/usecases/submit_review_usecase.dart';
import '../../features/reviews/presentation/bloc/review_bloc.dart';
import '../../features/tracking/data/datasources/tracking_remote_data_source.dart';
import '../../features/tracking/data/datasources/tracking_remote_data_source_impl.dart';
import '../../features/tracking/data/repositories/tracking_repository_impl.dart';
import '../../features/tracking/domain/repositories/tracking_repository.dart';
import '../../features/tracking/domain/usecases/watch_order_tracking_usecase.dart';
import '../../features/tracking/presentation/bloc/tracking_bloc.dart';
import '../bloc/locale/locale_bloc.dart';
import '../theme/bloc/theme_bloc.dart';
import '../utils/connectivity_checker.dart';
import '../utils/session_manager.dart';

final sl = GetIt.instance;

Future<void> setupServiceLocator() async {
  await _initCore();
  _initAuth();
  _initProfile();
  _initRestaurants();
  _initMenus();
  _initCart();
  _initTracking();
  _initOrders();
  _initReviews();
}

void _initCart() {
  sl.registerLazySingleton<CartRemoteDataSource>(
    () => CartRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(sl<CartRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => PlaceOrderUseCase(sl<CartRepository>()));

  sl.registerFactory(
    () => CartBloc(
      placeOrderUseCase: sl<PlaceOrderUseCase>(),
      checkAuthStatusUseCase: sl<CheckAuthStatusUseCase>(),
      getUserId: () => sl<SessionManager>().getUserId() ?? '',
    ),
  );
}

void _initAuth() {
  sl.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(
      firebaseAuth: sl<FirebaseAuth>(),
      firestore: sl<FirebaseFirestore>(),
      connectivityChecker: sl<ConnectivityChecker>(),
      sessionManager: sl<SessionManager>(),
    ),
  );

  sl.registerLazySingleton<AuthRepository>(
    () => AuthRepositoryImpl(sl<AuthRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => LoginUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => RegisterUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => CheckAuthStatusUseCase(sl<AuthRepository>()));
  sl.registerLazySingleton(() => LogoutUseCase(sl<AuthRepository>()));

  sl.registerFactory(
    () => AuthBloc(
      loginUseCase: sl<LoginUseCase>(),
      registerUseCase: sl<RegisterUseCase>(),
      checkAuthStatusUseCase: sl<CheckAuthStatusUseCase>(),
      logoutUseCase: sl<LogoutUseCase>(),
    ),
  );
}

void _initProfile() {
  sl.registerLazySingleton<ProfileRemoteDataSource>(
    () => ProfileRemoteDataSourceImpl(
      firestore: sl<FirebaseFirestore>(),
      firebaseAuth: sl<FirebaseAuth>(),
      connectivityChecker: sl<ConnectivityChecker>(),
    ),
  );

  sl.registerLazySingleton<ProfileRepository>(
    () => ProfileRepositoryImpl(sl<ProfileRemoteDataSource>()),
  );

  sl.registerLazySingleton(() => UpdateProfileUseCase(sl<ProfileRepository>()));

  sl.registerFactory(
    () => ProfileBloc(updateProfileUseCase: sl<UpdateProfileUseCase>()),
  );
  sl.registerFactory(() => LocaleBloc(sl<SessionManager>()));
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

  sl.registerFactory(
    () => RestaurantsBloc(
      getRestaurantsUseCase: sl<GetRestaurantsUseCase>(),
      getRestaurantByIdUseCase: sl<GetRestaurantByIdUseCase>(),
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

  sl.registerFactory(
    () =>
        MenuBloc(getMenuByRestaurantUseCase: sl<GetMenuByRestaurantUseCase>()),
  );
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

  sl.registerLazySingleton<ThemeBloc>(() => ThemeBloc(sl<SharedPreferences>()));
}

void _initTracking() {
  sl.registerLazySingleton<TrackingRemoteDataSource>(
    () => TrackingRemoteDataSourceImpl(firestore: sl<FirebaseFirestore>()),
  );

  sl.registerLazySingleton<TrackingRepository>(
    () => TrackingRepositoryImpl(sl<TrackingRemoteDataSource>()),
  );

  sl.registerLazySingleton(
    () => WatchOrderTrackingUseCase(sl<TrackingRepository>()),
  );

  sl.registerFactory(
    () => TrackingBloc(
      watchOrderTrackingUseCase: sl<WatchOrderTrackingUseCase>(),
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

  sl.registerLazySingleton(() => GetUserOrdersUseCase(sl<OrdersRepository>()));
  sl.registerLazySingleton(
    () => WatchUserOrdersUseCase(sl<OrdersRepository>()),
  );

  sl.registerFactory(
    () => OrdersBloc(
      getUserOrdersUseCase: sl<GetUserOrdersUseCase>(),
      watchUserOrdersUseCase: sl<WatchUserOrdersUseCase>(),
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

  sl.registerLazySingleton(() => SubmitReviewUseCase(sl<ReviewsRepository>()));

  sl.registerLazySingleton(
    () => GetRestaurantReviewsUseCase(sl<ReviewsRepository>()),
  );

  sl.registerLazySingleton(() => DeleteReviewUseCase(sl<ReviewsRepository>()));

  sl.registerFactory(
    () => ReviewBloc(
      submitReviewUseCase: sl<SubmitReviewUseCase>(),
      getRestaurantReviewsUseCase: sl<GetRestaurantReviewsUseCase>(),
    ),
  );
}
