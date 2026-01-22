import 'package:equatable/equatable.dart';

import '../../domain/entities/menu_item.dart';

sealed class MenusEvent extends Equatable {
  const MenusEvent();

  @override
  List<Object?> get props => [];
}

class MenuRequested extends MenusEvent {
  final String restaurantId;
  final bool refresh;

  const MenuRequested(this.restaurantId, {this.refresh = false});

  @override
  List<Object?> get props => [restaurantId, refresh];
}

class MenuItemAdded extends MenusEvent {
  final MenuItem item;

  const MenuItemAdded(this.item);

  @override
  List<Object?> get props => [item];
}

class MenuItemUpdated extends MenusEvent {
  final MenuItem item;

  const MenuItemUpdated(this.item);

  @override
  List<Object?> get props => [item];
}

class MenuItemDeleted extends MenusEvent {
  final String id;
  final String restaurantId;

  const MenuItemDeleted(this.id, this.restaurantId);

  @override
  List<Object?> get props => [id, restaurantId];
}
