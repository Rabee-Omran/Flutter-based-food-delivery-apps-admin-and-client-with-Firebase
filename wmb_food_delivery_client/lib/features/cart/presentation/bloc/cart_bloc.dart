import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/usecase/usecase.dart';
import '../../../auth/domain/usecases/check_auth_status_usecase.dart';
import '../../domain/entities/cart_item_entity.dart';
import '../../domain/usecases/place_order_usecase.dart';
import 'cart_event.dart';
import 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final PlaceOrderUseCase placeOrderUseCase;
  final CheckAuthStatusUseCase checkAuthStatusUseCase;
  final Function() getUserId;

  CartBloc({
    required this.placeOrderUseCase,
    required this.checkAuthStatusUseCase,
    required this.getUserId,
  }) : super(const CartLoaded()) {
    on<CartItemAdded>(onItemAdded);
    on<CartItemQuantityUpdated>(onQuantityUpdated);
    on<CartItemRemoved>(onItemRemoved);
    on<CartCleared>(onCleared);
    on<CheckoutStarted>(onCheckoutStarted);
    on<CheckoutAddressChanged>(onAddressChanged);
    on<CheckoutPaymentMethodChanged>(onPaymentMethodChanged);
    on<CheckoutLocationChanged>(onLocationChanged);
    on<PlaceOrderSubmitted>(onPlaceOrderSubmitted);
  }

  bool _variantsEqual(
    List<SelectedVariant> a,
    List<SelectedVariant> b,
  ) {
    if (a.length != b.length) return false;
    final aMap = {
      for (final v in a) v.variantName: v.selectedOption,
    };
    final bMap = {
      for (final v in b) v.variantName: v.selectedOption,
    };
    if (aMap.length != bMap.length) return false;
    for (final entry in aMap.entries) {
      if (bMap[entry.key] != entry.value) return false;
    }
    return true;
  }

  void onItemAdded(CartItemAdded event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;

      if (currentState.items.isNotEmpty &&
          currentState.restaurantId != event.item.restaurantId) {
        emit(const CartError('cartErrorSingleRestaurant'));
        return;
      }

      final existingIndex = currentState.items.indexWhere(
        (i) =>
            i.menuId == event.item.menuId &&
            _variantsEqual(i.selectedVariants, event.item.selectedVariants),
      );

      List<CartItemEntity> updatedItems;
      if (existingIndex >= 0) {
        updatedItems = List.from(currentState.items);
        final existingItem = updatedItems[existingIndex];
        updatedItems[existingIndex] = existingItem.copyWith(
          quantity: existingItem.quantity + event.item.quantity,
        );
      } else {
        updatedItems = List.from(currentState.items)..add(event.item);
      }

      emitUpdatedState(
        emit,
        updatedItems,
        event.item.restaurantId,
        event.restaurantName,
        currentState,
      );
    }
  }

  void onQuantityUpdated(
    CartItemQuantityUpdated event,
    Emitter<CartState> emit,
  ) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      if (event.quantity <= 0) {
        add(CartItemRemoved(
          event.menuId,
          selectedVariants: event.selectedVariants,
        ));
        return;
      }

      final updatedItems = currentState.items.map((item) {
        return item.menuId == event.menuId &&
                _variantsEqual(item.selectedVariants, event.selectedVariants)
            ? item.copyWith(quantity: event.quantity)
            : item;
      }).toList();

      emitUpdatedState(
        emit,
        updatedItems,
        currentState.restaurantId!,
        currentState.restaurantName,
        currentState,
      );
    }
  }

  void onItemRemoved(CartItemRemoved event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final updatedItems = currentState.items.where((i) {
        return !(i.menuId == event.menuId &&
            _variantsEqual(i.selectedVariants, event.selectedVariants));
      }).toList();

      emitUpdatedState(
        emit,
        updatedItems,
        currentState.restaurantId!,
        currentState.restaurantName,
        currentState,
      );
    }
  }

  void onCleared(CartCleared event, Emitter<CartState> emit) {
    emit(
      const CartLoaded(items: [], total: 0, subtotal: 0, restaurantId: null),
    );
  }

  Future<void> onCheckoutStarted(
    CheckoutStarted event,
    Emitter<CartState> emit,
  ) async {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;
      final result = await checkAuthStatusUseCase(const NoParams());
      result.fold((failure) {}, (user) {
        if (user != null &&
            (currentState.address == null || currentState.address!.isEmpty)) {
          emit(currentState.copyWith(address: user.address));
        }
      });
    }
  }

  void onAddressChanged(CheckoutAddressChanged event, Emitter<CartState> emit) {
    if (state is CartLoaded) {
      emit((state as CartLoaded).copyWith(address: event.address));
    }
  }

  void onPaymentMethodChanged(
    CheckoutPaymentMethodChanged event,
    Emitter<CartState> emit,
  ) {
    if (state is CartLoaded) {
      emit((state as CartLoaded).copyWith(paymentMethod: event.method));
    }
  }

  void onLocationChanged(
    CheckoutLocationChanged event,
    Emitter<CartState> emit,
  ) {
    if (state is CartLoaded) {
      emit(
        (state as CartLoaded).copyWith(userLat: event.lat, userLng: event.lng),
      );
    }
  }

  Future<void> onPlaceOrderSubmitted(
    PlaceOrderSubmitted event,
    Emitter<CartState> emit,
  ) async {
    if (state is CartLoaded) {
      final currentState = state as CartLoaded;

      if (currentState.items.isEmpty) {
        emit(const CartError('cartErrorEmpty'));
        return;
      }

      if (currentState.address == null || currentState.address!.isEmpty) {
        emit(const CartError('cartErrorAddressRequired'));
        emit(currentState);
        return;
      }

      emit(CartLoading());

      final userId = getUserId();
      if (userId == null) {
        emit(const CartError('cartErrorUserNotLoggedIn'));
        return;
      }

      final params = PlaceOrderParams(
        restaurantId: currentState.restaurantId!,
        restaurantName: currentState.restaurantName ?? 'Unknown Restaurant',
        userId: userId,
        address: currentState.address!,
        paymentMethod: currentState.paymentMethod,
        items: currentState.items,
        totalAmount: currentState.total,
        userLat: currentState.userLat,
        userLng: currentState.userLng,
      );

      final result = await placeOrderUseCase(params);

      result.fold(
        (failure) {
          emit(CartError(failure.message));
        },
        (orderId) {
          emit(OrderSuccess(orderId));
          add(CartCleared());
        },
      );
    }
  }

  void emitUpdatedState(
    Emitter<CartState> emit,
    List<CartItemEntity> items,
    String restaurantId,
    String? restaurantName,
    CartLoaded oldState,
  ) {
    final subtotal = items.fold(0.0, (sum, item) => sum + item.totalPrice);
    final total = subtotal;

    emit(
      oldState.copyWith(
        items: items,
        subtotal: subtotal,
        total: total,
        restaurantId: items.isEmpty ? null : restaurantId,
        restaurantName: items.isEmpty
            ? null
            : (restaurantName ?? oldState.restaurantName),
      ),
    );
  }
}
