import 'package:equatable/equatable.dart';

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
