import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/order_tracking_entity.dart';
import '../repositories/tracking_repository.dart';

class WatchOrderTrackingUseCase {
  final TrackingRepository repository;

  WatchOrderTrackingUseCase(this.repository);

  Stream<Either<Failure, OrderTrackingEntity>> call(String orderId) {
    return repository.watchOrder(orderId);
  }
}
