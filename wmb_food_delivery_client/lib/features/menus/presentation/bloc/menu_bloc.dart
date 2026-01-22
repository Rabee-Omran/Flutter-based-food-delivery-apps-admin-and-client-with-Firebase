import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/menu_item_entity.dart';
import '../../domain/usecases/get_menu_by_restaurant_usecase.dart';

abstract class MenuEvent extends Equatable {
  const MenuEvent();

  @override
  List<Object?> get props => [];
}

class MenuRequested extends MenuEvent {
  final String restaurantId;
  const MenuRequested(this.restaurantId);

  @override
  List<Object?> get props => [restaurantId];
}

class MenuRefreshed extends MenuEvent {
  final String restaurantId;
  const MenuRefreshed(this.restaurantId);

  @override
  List<Object?> get props => [restaurantId];
}

abstract class MenuState extends Equatable {
  const MenuState();

  @override
  List<Object?> get props => [];
}

class MenuInitial extends MenuState {}

class MenuLoading extends MenuState {}

class MenuLoaded extends MenuState {
  final List<MenuItemEntity> items;
  const MenuLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class MenuError extends MenuState {
  final String message;
  const MenuError(this.message);

  @override
  List<Object?> get props => [message];
}

class MenuBloc extends Bloc<MenuEvent, MenuState> {
  final GetMenuByRestaurantUseCase getMenuByRestaurantUseCase;

  MenuBloc({required this.getMenuByRestaurantUseCase}) : super(MenuInitial()) {
    on<MenuRequested>(_onMenuRequested);
    on<MenuRefreshed>(_onMenuRequested);
  }

  Future<void> _onMenuRequested(
    MenuEvent event,
    Emitter<MenuState> emit,
  ) async {
    final String restaurantId = (event is MenuRequested)
        ? event.restaurantId
        : (event as MenuRefreshed).restaurantId;

    emit(MenuLoading());
    final result = await getMenuByRestaurantUseCase(restaurantId);

    result.fold(
      (failure) => emit(MenuError(failure.message)),
      (items) => emit(MenuLoaded(items)),
    );
  }
}
