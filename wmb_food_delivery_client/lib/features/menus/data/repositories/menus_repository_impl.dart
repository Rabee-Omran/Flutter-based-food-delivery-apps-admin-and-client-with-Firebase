import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/menu_item_entity.dart';
import '../../domain/repositories/menus_repository.dart';
import '../datasources/menus_remote_data_source.dart';

class MenusRepositoryImpl implements MenusRepository {
  final MenusRemoteDataSource remoteDataSource;

  MenusRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<MenuItemEntity>>> getMenuByRestaurant(
    String restaurantId,
  ) async {
    try {
      final menuItems = await remoteDataSource.getMenuByRestaurant(
        restaurantId,
      );
      return Right(menuItems);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Server Error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
