import 'package:dartz/dartz.dart';

import '../../../../core/error/failures.dart';
import '../entities/menu_item_entity.dart';

abstract class MenusRepository {
  Future<Either<Failure, List<MenuItemEntity>>> getMenuByRestaurant(
    String restaurantId,
  );
}
