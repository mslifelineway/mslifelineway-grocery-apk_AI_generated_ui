// lib/app/data/models/cart_item_model.dart

class CartItemModel {
  final String id;
  final String productId;
  final String productName;
  final double price;
  final int quantity;
  final String unitId;
  final String unitName;
  final String imageUrl;

  CartItemModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.price,
    required this.quantity,
    required this.unitId,
    required this.unitName,
    required this.imageUrl,
  });

  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    return CartItemModel(
      id: json['id'],
      productId: json['product_id'],
      productName: json['product_name'],
      price: json['price'].toDouble(),
      quantity: json['quantity'],
      unitId: json['unit_id'],
      unitName: json['unit_name'],
      imageUrl: json['image_url'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'product_name': productName,
      'price': price,
      'quantity': quantity,
      'unit_id': unitId,
      'unit_name': unitName,
      'image_url': imageUrl,
    };
  }

  CartItemModel copyWith({
    String? id,
    String? productId,
    String? productName,
    double? price,
    int? quantity,
    String? unitId,
    String? unitName,
    String? imageUrl,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      price: price ?? this.price,
      quantity: quantity ?? this.quantity,
      unitId: unitId ?? this.unitId,
      unitName: unitName ?? this.unitName,
      imageUrl: imageUrl ?? this.imageUrl,
    );
  }
}
