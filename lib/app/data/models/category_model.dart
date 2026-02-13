// lib/app/data/models/category_model.dart

import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class CategoryModel {
  final String id;
  final String name;
  final IconData icon;
  final Color color;
  final int productCount;
  final String? imageUrl;
  final bool isActive;
  final int sortOrder;

  CategoryModel({
    required this.id,
    required this.name,
    required this.icon,
    required this.color,
    required this.productCount,
    this.imageUrl,
    this.isActive = true,
    this.sortOrder = 0,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'],
      name: json['name'],
      icon: _getIconFromString(json['icon']),
      color: _getColorFromString(json['color']),
      productCount: json['product_count'] ?? 0,
      imageUrl: json['image_url'],
      isActive: json['is_active'] ?? true,
      sortOrder: json['sort_order'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon.toString(),
      'color': color.value.toRadixString(16),
      'product_count': productCount,
      'image_url': imageUrl,
      'is_active': isActive,
      'sort_order': sortOrder,
    };
  }

  CategoryModel copyWith({
    String? id,
    String? name,
    IconData? icon,
    Color? color,
    int? productCount,
    String? imageUrl,
    bool? isActive,
    int? sortOrder,
  }) {
    return CategoryModel(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      productCount: productCount ?? this.productCount,
      imageUrl: imageUrl ?? this.imageUrl,
      isActive: isActive ?? this.isActive,
      sortOrder: sortOrder ?? this.sortOrder,
    );
  }

  static IconData _getIconFromString(String iconName) {
    switch (iconName) {
      case 'fruits':
      case 'Iconsax.citrus':
        return Iconsax.magic_star;
      case 'vegetables':
      case 'Iconsax.leaf':
        return Iconsax.lamp;
      case 'dairy':
      case 'Iconsax.milk':
        return Iconsax.milk;
      case 'meat':
        return Iconsax.magic_star;
      case 'pantry':
      case 'Iconsax.box':
        return Iconsax.box;
      case 'beverages':
      case 'Iconsax.drink':
        return Iconsax.magic_star;
      case 'bakery':
      case 'Iconsax.cake':
        return Iconsax.cake;
      case 'seafood':
      case 'Iconsax.fish':
        return Iconsax.magic_star;
      case 'frozen':
      case 'Iconsax.snow':
        return Iconsax.magic_star;
      case 'household':
      case 'Iconsax.home':
        return Iconsax.home;
      case 'personal_care':
      case 'Iconsax.health':
        return Iconsax.health;
      case 'baby':
      case 'Iconsax.baby':
        return Iconsax.magic_star;
      case 'pet':
      case 'Iconsax.pet':
        return Iconsax.pet;
      default:
        return Iconsax.category;
    }
  }

  static Color _getColorFromString(String colorString) {
    try {
      if (colorString.startsWith('#')) {
        return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
      } else {
        // Predefined colors
        switch (colorString) {
          case 'red':
            return Colors.red;
          case 'green':
            return Colors.green;
          case 'blue':
            return Colors.blue;
          case 'orange':
            return Colors.orange;
          case 'purple':
            return Colors.purple;
          case 'yellow':
            return Colors.yellow;
          case 'brown':
            return Colors.brown;
          case 'pink':
            return Colors.pink;
          case 'teal':
            return Colors.teal;
          default:
            return Colors.grey;
        }
      }
    } catch (e) {
      return Colors.grey;
    }
  }

  // Default categories for development
  static List<CategoryModel> getDefaultCategories() {
    return [
      CategoryModel(
        id: 'fruits',
        name: 'Fruits',
        icon: Iconsax.magic_star,
        color: Colors.orange,
        productCount: 45,
      ),
      CategoryModel(
        id: 'vegetables',
        name: 'Vegetables',
        icon: Iconsax.magic_star,
        color: Colors.green,
        productCount: 32,
      ),
      CategoryModel(
        id: 'dairy',
        name: 'Dairy & Eggs',
        icon: Iconsax.milk,
        color: Colors.blue,
        productCount: 28,
      ),
      CategoryModel(
        id: 'meat',
        name: 'Meat & Poultry',
        icon: Iconsax.magic_star,
        color: Colors.red,
        productCount: 15,
      ),
      CategoryModel(
        id: 'pantry',
        name: 'Pantry Staples',
        icon: Iconsax.box,
        color: Colors.brown,
        productCount: 67,
      ),
      CategoryModel(
        id: 'bakery',
        name: 'Bakery',
        icon: Iconsax.cake,
        color: Colors.amber,
        productCount: 23,
      ),
      CategoryModel(
        id: 'beverages',
        name: 'Beverages',
        icon: Iconsax.magic_star,
        color: Colors.cyan,
        productCount: 34,
      ),
      CategoryModel(
        id: 'frozen',
        name: 'Frozen Foods',
        icon: Iconsax.magic_star,
        color: Colors.lightBlue,
        productCount: 19,
      ),
    ];
  }
}
