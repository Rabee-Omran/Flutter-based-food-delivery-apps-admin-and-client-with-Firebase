import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/review_entity.dart';

class ReviewModel extends ReviewEntity {
  const ReviewModel({
    required super.id,
    required super.userId,
    required super.username,
    required super.restaurantId,
    required super.orderId,
    required super.rating,
    super.comment,
    required super.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'restaurantId': restaurantId,
      'orderId': orderId,
      'rating': rating,
      if (comment != null) 'comment': comment,
      'createdAt': FieldValue.serverTimestamp(),
    };
  }

  factory ReviewModel.fromSnapshot(DocumentSnapshot doc, String username) {
    final data = doc.data() as Map<String, dynamic>;
    return ReviewModel(
      id: doc.id,
      userId: data['userId'] as String,
      username: username,
      restaurantId: data['restaurantId'] as String,
      orderId: data['orderId'] as String,
      rating: data['rating'] as int,
      comment: data['comment'] as String?,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }
}

