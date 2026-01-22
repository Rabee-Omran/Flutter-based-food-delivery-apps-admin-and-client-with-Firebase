import 'package:dartz/dartz.dart';

import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../domain/entities/menu_item.dart';
import '../../domain/repositories/menus_repository.dart';
import '../datasources/menus_remote_data_source.dart';
import '../models/menu_item_model.dart';

class MenusRepositoryImpl implements MenusRepository {
  final MenusRemoteDataSource remoteDataSource;

  MenusRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, List<MenuItem>>> getMenuByRestaurant(
    String restaurantId,
  ) async {
    try {
      final remoteMenu = await remoteDataSource.getMenuByRestaurant(
        restaurantId,
      );
      return Right(remoteMenu);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> addMenuItem(MenuItem menuItem) async {
    try {
      await remoteDataSource.addMenuItem(MenuItemModel.fromEntity(menuItem));
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> updateMenuItem(MenuItem menuItem) async {
    try {
      await remoteDataSource.updateMenuItem(MenuItemModel.fromEntity(menuItem));
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, void>> deleteMenuItem(String id) async {
    try {
      await remoteDataSource.deleteMenuItem(id);
      return const Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message ?? 'Unknown error'));
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }
}
