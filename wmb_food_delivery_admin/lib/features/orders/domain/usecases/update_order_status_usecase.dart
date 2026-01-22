import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/orders_repository.dart';

class UpdateOrderStatusUseCase {
  final OrdersRepository repository;

  UpdateOrderStatusUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateOrderStatusParams params) async {
    const validStatuses = ['pending', 'confirmed', 'delivered', 'canceled'];
    if (!validStatuses.contains(params.status)) {
      return Left(
        ValidationFailure(
          'Invalid order status. Must be one of: ${validStatuses.join(', ')}',
        ),
      );
    }

    return await repository.updateOrderStatus(
      params.orderId,
      params.status,
      params.cancellationReason,
    );
  }
}

class UpdateOrderStatusParams extends Equatable {
  final String orderId;
  final String status;
  final String? cancellationReason;

  const UpdateOrderStatusParams({
    required this.orderId,
    required this.status,
    this.cancellationReason,
  });

  @override
  List<Object?> get props => [orderId, status, cancellationReason];
}
