import 'package:flutter/material.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';

class BannerModel {
  final String id;
  final String title;
  final String description;
  final String? imageUrl;
  final Color? backgroundColor;
  final String? buttonText;
  final String? actionUrl;
  final BannerActionType actionType;
  final Map<String, dynamic>? actionData;
  final int sortOrder;
  final bool isActive;

  BannerModel({
    required this.id,
    required this.title,
    required this.description,
    this.imageUrl,
    this.backgroundColor,
    this.buttonText,
    this.actionUrl,
    this.actionType = BannerActionType.product,
    this.actionData,
    this.sortOrder = 0,
    this.isActive = true,
  });

  factory BannerModel.fromJson(Map<String, dynamic> json) {
    return BannerModel(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      imageUrl: json['image_url'],
      backgroundColor: json['background_color'] != null
          ? _getColorFromString(json['background_color'])
          : null,
      buttonText: json['button_text'],
      actionUrl: json['action_url'],
      actionType: _getActionTypeFromString(json['action_type']),
      actionData: json['action_data'],
      sortOrder: json['sort_order'] ?? 0,
      isActive: json['is_active'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'image_url': imageUrl,
      'background_color': backgroundColor?.value.toRadixString(16),
      'button_text': buttonText,
      'action_url': actionUrl,
      'action_type': actionType.toString(),
      'action_data': actionData,
      'sort_order': sortOrder,
      'is_active': isActive,
    };
  }

  BannerModel copyWith({
    String? id,
    String? title,
    String? description,
    String? imageUrl,
    Color? backgroundColor,
    String? buttonText,
    String? actionUrl,
    BannerActionType? actionType,
    Map<String, dynamic>? actionData,
    int? sortOrder,
    bool? isActive,
  }) {
    return BannerModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      imageUrl: imageUrl ?? this.imageUrl,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      buttonText: buttonText ?? this.buttonText,
      actionUrl: actionUrl ?? this.actionUrl,
      actionType: actionType ?? this.actionType,
      actionData: actionData ?? this.actionData,
      sortOrder: sortOrder ?? this.sortOrder,
      isActive: isActive ?? this.isActive,
    );
  }

  static Color _getColorFromString(String colorString) {
    try {
      if (colorString.startsWith('#')) {
        return Color(int.parse(colorString.replaceFirst('#', '0xFF')));
      }
      // Predefined colors
      switch (colorString.toLowerCase()) {
        case 'primary':
          return AppColors.primary;
        case 'secondary':
          return AppColors.secondary;
        case 'accent':
          return AppColors.accent;
        default:
          return AppColors.primary;
      }
    } catch (e) {
      return AppColors.primary;
    }
  }

  static BannerActionType _getActionTypeFromString(String? type) {
    switch (type) {
      case 'category':
        return BannerActionType.category;
      case 'product':
        return BannerActionType.product;
      case 'url':
        return BannerActionType.url;
      case 'deeplink':
        return BannerActionType.deeplink;
      case 'promotion':
        return BannerActionType.promotion;
      default:
        return BannerActionType.product;
    }
  }

  // Default banners for development
  static List<BannerModel> getDefaultBanners() {
    return [
      BannerModel(
        id: '1',
        title: '50% OFF',
        description: 'On your first order',
        backgroundColor: AppColors.primary,
        buttonText: 'Shop Now',
        actionType: BannerActionType.promotion,
        actionData: {'promo_code': 'FIRST50'},
      ),
      BannerModel(
        id: '2',
        title: 'Free Delivery',
        description: 'On orders above \$50',
        backgroundColor: Colors.orange,
        buttonText: 'Order Now',
        actionType: BannerActionType.deeplink,
        actionUrl: 'groceryapp://promo/free-delivery',
      ),
      BannerModel(
        id: '3',
        title: 'Summer Sale',
        description: 'Up to 30% off on fresh fruits',
        backgroundColor: Colors.pink,
        buttonText: 'View Deals',
        actionType: BannerActionType.category,
        actionData: {'category_id': 'fruits'},
      ),
    ];
  }
}

enum BannerActionType { product, category, url, deeplink, promotion }
