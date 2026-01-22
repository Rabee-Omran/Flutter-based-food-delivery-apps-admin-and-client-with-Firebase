import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/menu_item.dart';

abstract class MenusRepository {
  Future<Either<Failure, List<MenuItem>>> getMenuByRestaurant(
    String restaurantId,
  );
  Future<Either<Failure, void>> addMenuItem(MenuItem menuItem);
  Future<Either<Failure, void>> updateMenuItem(MenuItem menuItem);
  Future<Either<Failure, void>> deleteMenuItem(String id);
}
