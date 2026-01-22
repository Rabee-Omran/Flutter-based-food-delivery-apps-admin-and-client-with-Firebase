import 'package:equatable/equatable.dart';

import '../../domain/entities/restaurant.dart';

sealed class RestaurantsEvent extends Equatable {
  const RestaurantsEvent();

  @override
  List<Object?> get props => [];
}

class RestaurantsRequested extends RestaurantsEvent {
  final bool refresh;

  const RestaurantsRequested({this.refresh = false});

  @override
  List<Object?> get props => [refresh];
}

class RestaurantsLoadMoreRequested extends RestaurantsEvent {
  const RestaurantsLoadMoreRequested();
}

class RestaurantDetailsRequested extends RestaurantsEvent {
  final String id;

  const RestaurantDetailsRequested(this.id);

  @override
  List<Object?> get props => [id];
}

class RestaurantAdded extends RestaurantsEvent {
  final Restaurant restaurant;

  const RestaurantAdded(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

class RestaurantUpdated extends RestaurantsEvent {
  final Restaurant restaurant;

  const RestaurantUpdated(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

class RestaurantDeleted extends RestaurantsEvent {
  final String id;

  const RestaurantDeleted(this.id);

  @override
  List<Object?> get props => [id];
}
