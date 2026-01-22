import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/add_menu_item_usecase.dart';
import '../../domain/usecases/delete_menu_item_usecase.dart';
import '../../domain/usecases/get_menu_by_restaurant_usecase.dart';
import '../../domain/usecases/update_menu_item_usecase.dart';
import 'menus_event.dart';
import 'menus_state.dart';

class MenusBloc extends Bloc<MenusEvent, MenusState> {
  final GetMenuByRestaurantUseCase getMenuByRestaurantUseCase;
  final AddMenuItemUseCase addMenuItemUseCase;
  final UpdateMenuItemUseCase updateMenuItemUseCase;
  final DeleteMenuItemUseCase deleteMenuItemUseCase;

  MenusBloc({
    required this.getMenuByRestaurantUseCase,
    required this.addMenuItemUseCase,
    required this.updateMenuItemUseCase,
    required this.deleteMenuItemUseCase,
  }) : super(const MenusInitial()) {
    on<MenuRequested>(_onMenuRequested);
    on<MenuItemAdded>(_onMenuItemAdded);
    on<MenuItemUpdated>(_onMenuItemUpdated);
    on<MenuItemDeleted>(_onMenuItemDeleted);
  }

  Future<void> _onMenuRequested(
    MenuRequested event,
    Emitter<MenusState> emit,
  ) async {
    if (!event.refresh) {
      emit(const MenusLoading());
    }

    final result = await getMenuByRestaurantUseCase(event.restaurantId);

    result.fold(
      (failure) => emit(MenusError(failure.message)),
      (items) => emit(MenusLoaded(items)),
    );
  }

  Future<void> _onMenuItemAdded(
    MenuItemAdded event,
    Emitter<MenusState> emit,
  ) async {
    emit(const MenusLoading());
    final result = await addMenuItemUseCase(event.item);
    result.fold((failure) => emit(MenusError(failure.message)), (_) {
      emit(const MenusOperationSuccess('Menu item added successfully'));
      add(MenuRequested(event.item.restaurantId, refresh: true));
    });
  }

  Future<void> _onMenuItemUpdated(
    MenuItemUpdated event,
    Emitter<MenusState> emit,
  ) async {
    emit(const MenusLoading());
    final result = await updateMenuItemUseCase(event.item);
    result.fold((failure) => emit(MenusError(failure.message)), (_) {
      emit(const MenusOperationSuccess('Menu item updated successfully'));
      add(MenuRequested(event.item.restaurantId, refresh: true));
    });
  }

  Future<void> _onMenuItemDeleted(
    MenuItemDeleted event,
    Emitter<MenusState> emit,
  ) async {
    emit(const MenusLoading());
    final result = await deleteMenuItemUseCase(event.id);
    result.fold((failure) => emit(MenusError(failure.message)), (_) {
      emit(const MenusOperationSuccess('Menu item deleted successfully'));
      add(MenuRequested(event.restaurantId, refresh: true));
    });
  }
}
