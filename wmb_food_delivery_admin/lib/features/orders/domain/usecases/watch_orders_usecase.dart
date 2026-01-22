import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/order.dart';
import '../repositories/orders_repository.dart';

class WatchOrdersUseCase {
  final OrdersRepository repository;

  WatchOrdersUseCase(this.repository);

  Stream<Either<Failure, List<OrderEntity>>> call() {
    return repository.watchOrders();
  }
}
