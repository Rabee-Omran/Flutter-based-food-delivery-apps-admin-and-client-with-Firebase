import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/order_summary_entity.dart';
import '../repositories/orders_repository.dart';

class WatchUserOrdersUseCase {
  final OrdersRepository repository;

  WatchUserOrdersUseCase(this.repository);

  Stream<Either<Failure, List<OrderSummaryEntity>>> call(String userId) {
    return repository.watchUserOrders(userId);
  }
}

