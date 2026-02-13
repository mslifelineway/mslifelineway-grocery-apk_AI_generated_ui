// lib/app/data/models/product_model.dart

import 'package:grocery_app/app/data/models/review_model.dart';

class ProductModel {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double discountedPrice;
  final int discount;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final List<ProductUnit> units;
  final bool isFavorite;
  final List<ReviewModel> reviews;
  final NutritionalInfo? nutritionalInfo;
  final String sku;
  final String categoryId;
  final List<String> tags;
  final int stockQuantity;
  final bool isAvailable;
  final String? origin;
  final String? expiryDate;
  final String? storageInstructions;

  ProductModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.discountedPrice,
    required this.discount,
    required this.images,
    required this.rating,
    required this.reviewCount,
    required this.units,
    required this.isFavorite,
    required this.reviews,
    this.nutritionalInfo,
    required this.sku,
    required this.categoryId,
    this.tags = const [],
    required this.stockQuantity,
    this.isAvailable = true,
    this.origin,
    this.expiryDate,
    this.storageInstructions,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      discountedPrice: (json['discounted_price'] ?? json['price'] ?? 0)
          .toDouble(),
      discount: json['discount'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['review_count'] ?? 0,
      units: (json['units'] as List? ?? [])
          .map((unit) => ProductUnit.fromJson(unit))
          .toList(),
      isFavorite: json['is_favorite'] ?? false,
      reviews: (json['reviews'] as List? ?? [])
          .map((review) => ReviewModel.fromJson(review))
          .toList(),
      nutritionalInfo: json['nutritional_info'] != null
          ? NutritionalInfo.fromJson(json['nutritional_info'])
          : null,
      sku: json['sku'] ?? '',
      categoryId: json['category_id'] ?? '',
      tags: List<String>.from(json['tags'] ?? []),
      stockQuantity: json['stock_quantity'] ?? 0,
      isAvailable: json['is_available'] ?? true,
      origin: json['origin'],
      expiryDate: json['expiry_date'],
      storageInstructions: json['storage_instructions'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'description': description,
      'price': price,
      'discounted_price': discountedPrice,
      'discount': discount,
      'images': images,
      'rating': rating,
      'review_count': reviewCount,
      'units': units.map((unit) => unit.toJson()).toList(),
      'is_favorite': isFavorite,
      'reviews': reviews.map((review) => review.toJson()).toList(),
      'nutritional_info': nutritionalInfo?.toJson(),
      'sku': sku,
      'category_id': categoryId,
      'tags': tags,
      'stock_quantity': stockQuantity,
      'is_available': isAvailable,
      'origin': origin,
      'expiry_date': expiryDate,
      'storage_instructions': storageInstructions,
    };
  }

  ProductModel copyWith({
    String? id,
    String? name,
    String? brand,
    String? description,
    double? price,
    double? discountedPrice,
    int? discount,
    List<String>? images,
    double? rating,
    int? reviewCount,
    List<ProductUnit>? units,
    bool? isFavorite,
    List<ReviewModel>? reviews,
    NutritionalInfo? nutritionalInfo,
    String? sku,
    String? categoryId,
    List<String>? tags,
    int? stockQuantity,
    bool? isAvailable,
    String? origin,
    String? expiryDate,
    String? storageInstructions,
  }) {
    return ProductModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      description: description ?? this.description,
      price: price ?? this.price,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      discount: discount ?? this.discount,
      images: images ?? this.images,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      units: units ?? this.units,
      isFavorite: isFavorite ?? this.isFavorite,
      reviews: reviews ?? this.reviews,
      nutritionalInfo: nutritionalInfo ?? this.nutritionalInfo,
      sku: sku ?? this.sku,
      categoryId: categoryId ?? this.categoryId,
      tags: tags ?? this.tags,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      isAvailable: isAvailable ?? this.isAvailable,
      origin: origin ?? this.origin,
      expiryDate: expiryDate ?? this.expiryDate,
      storageInstructions: storageInstructions ?? this.storageInstructions,
    );
  }

  static ProductModel empty() {
    return ProductModel(
      id: '',
      name: '',
      brand: '',
      description: '',
      price: 0,
      discountedPrice: 0,
      discount: 0,
      images: [],
      rating: 0,
      reviewCount: 0,
      units: [],
      isFavorite: false,
      reviews: [],
      sku: '',
      categoryId: '',
      stockQuantity: 0,
      isAvailable: true,
    );
  }

  // Mock product for development
  static ProductModel getMockProduct() {
    return ProductModel(
      id: '1',
      name: 'Fresh Organic Apples',
      brand: 'Nature\'s Best',
      description:
          'Sweet and crispy organic apples. Perfect for healthy snacking and baking.',
      price: 5.99,
      discountedPrice: 4.49,
      discount: 25,
      images: [
        'https://example.com/apple1.jpg',
        'https://example.com/apple2.jpg',
      ],
      rating: 4.5,
      reviewCount: 128,
      units: [
        ProductUnit(id: 'kg', name: 'Kilogram', priceMultiplier: 1.0),
        ProductUnit(id: 'lb', name: 'Pound', priceMultiplier: 0.45),
        ProductUnit(id: 'piece', name: 'Piece', priceMultiplier: 0.2),
      ],
      isFavorite: false,
      reviews: [],
      nutritionalInfo: NutritionalInfo(
        calories: 95,
        protein: 0.5,
        carbs: 25,
        fat: 0.3,
        fiber: 4,
      ),
      sku: 'FRT-APP-001',
      categoryId: 'fruits',
      tags: ['organic', 'fresh', 'fruits'],
      stockQuantity: 150,
      isAvailable: true,
      origin: 'USA',
      storageInstructions: 'Store in refrigerator',
    );
  }
}

class ProductUnit {
  final String id;
  final String name;
  final double priceMultiplier;

  ProductUnit({
    required this.id,
    required this.name,
    required this.priceMultiplier,
  });

  factory ProductUnit.fromJson(Map<String, dynamic> json) {
    return ProductUnit(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      priceMultiplier: (json['price_multiplier'] ?? 1.0).toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'name': name, 'price_multiplier': priceMultiplier};
  }
}

class NutritionalInfo {
  final double calories;
  final double protein;
  final double carbs;
  final double fat;
  final double fiber;
  final double? sugar;
  final double? sodium;

  NutritionalInfo({
    required this.calories,
    required this.protein,
    required this.carbs,
    required this.fat,
    required this.fiber,
    this.sugar,
    this.sodium,
  });

  factory NutritionalInfo.fromJson(Map<String, dynamic> json) {
    return NutritionalInfo(
      calories: (json['calories'] ?? 0).toDouble(),
      protein: (json['protein'] ?? 0).toDouble(),
      carbs: (json['carbs'] ?? 0).toDouble(),
      fat: (json['fat'] ?? 0).toDouble(),
      fiber: (json['fiber'] ?? 0).toDouble(),
      sugar: json['sugar']?.toDouble(),
      sodium: json['sodium']?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'calories': calories,
      'protein': protein,
      'carbs': carbs,
      'fat': fat,
      'fiber': fiber,
      'sugar': sugar,
      'sodium': sodium,
    };
  }
}
