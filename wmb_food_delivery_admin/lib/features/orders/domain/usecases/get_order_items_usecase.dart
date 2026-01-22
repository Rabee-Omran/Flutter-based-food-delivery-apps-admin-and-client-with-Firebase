import 'package:dartz/dartz.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/usecase/usecase.dart';
import '../entities/order_item.dart';
import '../repositories/orders_repository.dart';

class GetOrderItemsUseCase implements UseCase<List<OrderItemEntity>, String> {
  final OrdersRepository repository;

  GetOrderItemsUseCase(this.repository);

  @override
  Future<Either<Failure, List<OrderItemEntity>>> call(String orderId) async {
    return await repository.getOrderItems(orderId);
  }
}
