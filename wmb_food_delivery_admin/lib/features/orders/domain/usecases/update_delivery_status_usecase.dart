import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import '../../../../core/error/failures.dart';
import '../repositories/orders_repository.dart';

class UpdateDeliveryStatusUseCase {
  final OrdersRepository repository;

  UpdateDeliveryStatusUseCase(this.repository);

  Future<Either<Failure, void>> call(UpdateDeliveryStatusParams params) async {
    const validStatuses = [
      'pending',
      'assigned',
      'on_the_way',
      'delivered',
      'canceled',
    ];
    if (!validStatuses.contains(params.status)) {
      return Left(
        ValidationFailure(
          'Invalid delivery status. Must be one of: ${validStatuses.join(', ')}',
        ),
      );
    }

    return await repository.updateDeliveryStatus(
      params.orderId,
      params.status,
      params.cancellationReason,
    );
  }
}

class UpdateDeliveryStatusParams extends Equatable {
  final String orderId;
  final String status;
  final String? cancellationReason;

  const UpdateDeliveryStatusParams({
    required this.orderId,
    required this.status,
    this.cancellationReason,
  });

  @override
  List<Object?> get props => [orderId, status, cancellationReason];
}
