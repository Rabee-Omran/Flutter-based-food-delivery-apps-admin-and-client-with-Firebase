import 'package:equatable/equatable.dart';

import '../../domain/entities/restaurant.dart';

sealed class RestaurantsState extends Equatable {
  const RestaurantsState();

  @override
  List<Object?> get props => [];
}

class RestaurantsInitial extends RestaurantsState {
  const RestaurantsInitial();
}

class RestaurantsLoading extends RestaurantsState {
  const RestaurantsLoading();
}

class RestaurantsLoaded extends RestaurantsState {
  final List<Restaurant> items;
  final bool isLoadingMore;
  final bool hasMore;
  final String searchQuery;

  const RestaurantsLoaded({
    required this.items,
    this.isLoadingMore = false,
    this.hasMore = true,
    this.searchQuery = '',
  });

  RestaurantsLoaded copyWith({
    List<Restaurant>? items,
    bool? isLoadingMore,
    bool? hasMore,
    String? searchQuery,
  }) {
    return RestaurantsLoaded(
      items: items ?? this.items,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      hasMore: hasMore ?? this.hasMore,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [items, isLoadingMore, hasMore, searchQuery];
}

class RestaurantDetailsLoaded extends RestaurantsState {
  final Restaurant restaurant;

  const RestaurantDetailsLoaded(this.restaurant);

  @override
  List<Object?> get props => [restaurant];
}

class RestaurantsError extends RestaurantsState {
  final String message;

  const RestaurantsError(this.message);

  @override
  List<Object?> get props => [message];
}

class RestaurantsOperationSuccess extends RestaurantsState {
  final String message;

  const RestaurantsOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
