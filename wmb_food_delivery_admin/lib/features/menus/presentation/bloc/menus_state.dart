import 'package:equatable/equatable.dart';

import '../../domain/entities/menu_item.dart';

sealed class MenusState extends Equatable {
  const MenusState();

  @override
  List<Object?> get props => [];
}

class MenusInitial extends MenusState {
  const MenusInitial();
}

class MenusLoading extends MenusState {
  const MenusLoading();
}

class MenusLoaded extends MenusState {
  final List<MenuItem> items;

  const MenusLoaded(this.items);

  @override
  List<Object?> get props => [items];
}

class MenusError extends MenusState {
  final String message;

  const MenusError(this.message);

  @override
  List<Object?> get props => [message];
}

class MenusOperationSuccess extends MenusState {
  final String message;

  const MenusOperationSuccess(this.message);

  @override
  List<Object?> get props => [message];
}
