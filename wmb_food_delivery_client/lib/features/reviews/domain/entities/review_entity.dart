import 'package:equatable/equatable.dart';

class ReviewEntity extends Equatable {
  final String id;
  final String userId;
  final String username;
  final String restaurantId;
  final String orderId;
  final int rating;
  final String? comment;
  final DateTime createdAt;

  const ReviewEntity({
    required this.id,
    required this.userId,
    required this.username,
    required this.restaurantId,
    required this.orderId,
    required this.rating,
    this.comment,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [
    id,
    userId,
    username,
    restaurantId,
    orderId,
    rating,
    comment,
    createdAt,
  ];
}
