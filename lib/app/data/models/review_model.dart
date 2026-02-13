class ReviewModel {
  final String id;
  final String userName;
  final String? userAvatar;
  final double rating;
  final String comment;
  final List<String> images;
  final String date;
  final int helpfulCount;
  final bool isVerifiedPurchase;
  final String? productId;
  final String? productName;

  ReviewModel({
    required this.id,
    required this.userName,
    this.userAvatar,
    required this.rating,
    required this.comment,
    required this.images,
    required this.date,
    this.helpfulCount = 0,
    this.isVerifiedPurchase = false,
    this.productId,
    this.productName,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    return ReviewModel(
      id: json['id'] ?? '',
      userName: json['user_name'] ?? 'Anonymous',
      userAvatar: json['user_avatar'],
      rating: (json['rating'] ?? 0).toDouble(),
      comment: json['comment'] ?? '',
      images: List<String>.from(json['images'] ?? []),
      date: json['date'] ?? DateTime.now().toIso8601String(),
      helpfulCount: json['helpful_count'] ?? 0,
      isVerifiedPurchase: json['is_verified_purchase'] ?? false,
      productId: json['product_id'],
      productName: json['product_name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_name': userName,
      'user_avatar': userAvatar,
      'rating': rating,
      'comment': comment,
      'images': images,
      'date': date,
      'helpful_count': helpfulCount,
      'is_verified_purchase': isVerifiedPurchase,
      'product_id': productId,
      'product_name': productName,
    };
  }

  ReviewModel copyWith({
    String? id,
    String? userName,
    String? userAvatar,
    double? rating,
    String? comment,
    List<String>? images,
    String? date,
    int? helpfulCount,
    bool? isVerifiedPurchase,
    String? productId,
    String? productName,
  }) {
    return ReviewModel(
      id: id ?? this.id,
      userName: userName ?? this.userName,
      userAvatar: userAvatar ?? this.userAvatar,
      rating: rating ?? this.rating,
      comment: comment ?? this.comment,
      images: images ?? this.images,
      date: date ?? this.date,
      helpfulCount: helpfulCount ?? this.helpfulCount,
      isVerifiedPurchase: isVerifiedPurchase ?? this.isVerifiedPurchase,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
    );
  }

  // Mock review for development
  static ReviewModel getMockReview() {
    return ReviewModel(
      id: '1',
      userName: 'John Doe',
      userAvatar: null,
      rating: 4.5,
      comment:
          'Great quality apples! Very fresh and tasty. Will definitely buy again.',
      images: [],
      date: '2024-01-15',
      helpfulCount: 12,
      isVerifiedPurchase: true,
    );
  }
}
