import 'package:dartz/dartz.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/error/failures.dart';
import '../../domain/entities/order_summary_entity.dart';
import '../../domain/usecases/get_user_orders_usecase.dart';
import '../../domain/usecases/watch_user_orders_usecase.dart';
import 'orders_event.dart';
import 'orders_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final GetUserOrdersUseCase getUserOrdersUseCase;
  final WatchUserOrdersUseCase watchUserOrdersUseCase;

  OrdersBloc({
    required this.getUserOrdersUseCase,
    required this.watchUserOrdersUseCase,
  }) : super(OrdersInitial()) {
    on<OrdersRequested>(_onOrdersRequested);
    on<WatchOrdersStarted>(_onWatchOrdersStarted);
  }

  Future<void> _onOrdersRequested(
    OrdersRequested event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());

    final result = await getUserOrdersUseCase(event.userId);

    result.fold(
      (failure) => emit(OrdersError(failure.message)),
      (orders) => emit(OrdersLoaded(orders)),
    );
  }

  Future<void> _onWatchOrdersStarted(
    WatchOrdersStarted event,
    Emitter<OrdersState> emit,
  ) async {
    emit(OrdersLoading());
    await emit.forEach<Either<Failure, List<OrderSummaryEntity>>>(
      watchUserOrdersUseCase(event.userId),
      onData: (result) {
        return result.fold(
          (failure) => OrdersError(failure.message),
          (orders) => OrdersLoaded(orders),
        );
      },
      onError: (error, stackTrace) {
        return OrdersError(error.toString());
      },
    );
  }
}
