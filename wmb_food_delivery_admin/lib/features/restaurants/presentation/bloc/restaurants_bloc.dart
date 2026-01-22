import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/restaurants_repository.dart';
import '../../domain/usecases/add_restaurant_usecase.dart';
import '../../domain/usecases/delete_restaurant_usecase.dart';
import '../../domain/usecases/get_restaurant_by_id_usecase.dart';
import '../../domain/usecases/get_restaurants_usecase.dart';
import '../../domain/usecases/update_restaurant_usecase.dart';
import 'restaurants_event.dart';
import 'restaurants_state.dart';

class RestaurantsBloc extends Bloc<RestaurantsEvent, RestaurantsState> {
  final GetRestaurantsUseCase getRestaurantsUseCase;
  final GetRestaurantByIdUseCase getRestaurantByIdUseCase;
  final AddRestaurantUseCase addRestaurantUseCase;
  final UpdateRestaurantUseCase updateRestaurantUseCase;
  final DeleteRestaurantUseCase deleteRestaurantUseCase;

  static const int _pageSize = 10;

  RestaurantsBloc({
    required this.getRestaurantsUseCase,
    required this.getRestaurantByIdUseCase,
    required this.addRestaurantUseCase,
    required this.updateRestaurantUseCase,
    required this.deleteRestaurantUseCase,
  }) : super(const RestaurantsInitial()) {
    on<RestaurantsRequested>(_onRestaurantsRequested);
    on<RestaurantsLoadMoreRequested>(_onRestaurantsLoadMoreRequested);
    on<RestaurantDetailsRequested>(_onRestaurantDetailsRequested);
    on<RestaurantAdded>(_onRestaurantAdded);
    on<RestaurantUpdated>(_onRestaurantUpdated);
    on<RestaurantDeleted>(_onRestaurantDeleted);
  }

  Future<void> _onRestaurantsRequested(
    RestaurantsRequested event,
    Emitter<RestaurantsState> emit,
  ) async {
    if (event.refresh) {
    } else {
      emit(const RestaurantsLoading());
    }

    final result = await getRestaurantsUseCase(
      const RestaurantPageParams(limit: _pageSize),
    );

    result.fold(
      (failure) => emit(RestaurantsError(failure.message)),
      (restaurants) => emit(
        RestaurantsLoaded(
          items: restaurants,
          hasMore: restaurants.length >= _pageSize,
        ),
      ),
    );
  }

  Future<void> _onRestaurantsLoadMoreRequested(
    RestaurantsLoadMoreRequested event,
    Emitter<RestaurantsState> emit,
  ) async {
    if (state is! RestaurantsLoaded) return;
    final currentState = state as RestaurantsLoaded;
    if (currentState.isLoadingMore || !currentState.hasMore) return;

    emit(currentState.copyWith(isLoadingMore: true));

    final lastId = currentState.items.last.id;
    final result = await getRestaurantsUseCase(
      RestaurantPageParams(limit: _pageSize, startAfterId: lastId),
    );

    result.fold((failure) => emit(RestaurantsError(failure.message)), (
      newRestaurants,
    ) {
      emit(
        currentState.copyWith(
          items: [...currentState.items, ...newRestaurants],
          isLoadingMore: false,
          hasMore: newRestaurants.length >= _pageSize,
        ),
      );
    });
  }

  Future<void> _onRestaurantDetailsRequested(
    RestaurantDetailsRequested event,
    Emitter<RestaurantsState> emit,
  ) async {
    emit(const RestaurantsLoading());

    final result = await getRestaurantByIdUseCase(event.id);

    result.fold(
      (failure) => emit(RestaurantsError(failure.message)),
      (restaurant) => emit(RestaurantDetailsLoaded(restaurant)),
    );
  }

  Future<void> _onRestaurantAdded(
    RestaurantAdded event,
    Emitter<RestaurantsState> emit,
  ) async {
    emit(const RestaurantsLoading());
    final result = await addRestaurantUseCase(event.restaurant);
    result.fold((failure) => emit(RestaurantsError(failure.message)), (_) {
      emit(const RestaurantsOperationSuccess('Restaurant added successfully'));
      add(const RestaurantsRequested(refresh: true));
    });
  }

  Future<void> _onRestaurantUpdated(
    RestaurantUpdated event,
    Emitter<RestaurantsState> emit,
  ) async {
    emit(const RestaurantsLoading());
    final result = await updateRestaurantUseCase(event.restaurant);
    result.fold((failure) => emit(RestaurantsError(failure.message)), (_) {
      emit(
        const RestaurantsOperationSuccess('Restaurant updated successfully'),
      );
      add(const RestaurantsRequested(refresh: true));
    });
  }

  Future<void> _onRestaurantDeleted(
    RestaurantDeleted event,
    Emitter<RestaurantsState> emit,
  ) async {
    emit(const RestaurantsLoading());
    final result = await deleteRestaurantUseCase(event.id);
    result.fold((failure) => emit(RestaurantsError(failure.message)), (_) {
      emit(
        const RestaurantsOperationSuccess('Restaurant deleted successfully'),
      );
      add(const RestaurantsRequested(refresh: true));
    });
  }
}
