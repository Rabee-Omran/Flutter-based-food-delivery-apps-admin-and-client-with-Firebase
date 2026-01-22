import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/order_tracking_entity.dart';

abstract class TrackingRepository {
  Stream<Either<Failure, OrderTrackingEntity>> watchOrder(String orderId);
}
