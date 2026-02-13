import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/user_model.dart';

class StorageService extends GetxService {
  final GetStorage _storage = Get.find();

  Future<void> write(String key, dynamic value) async {
    await _storage.write(key, value);
  }

  Future<T?> read<T>(String key) async {
    return _storage.read<T>(key);
  }

  Future<void> remove(String key) async {
    await _storage.remove(key);
  }

  Future<void> clear() async {
    await _storage.erase();
  }

  Future<bool> hasData(String key) async {
    return _storage.hasData(key);
  }

  // User specific methods
  Future<UserModel?> getUser() async {
    final userJson = await read<Map<String, dynamic>>('user');
    if (userJson == null) return null;
    return UserModel.fromJson(userJson);
  }

  Future<void> saveUser(UserModel user) async {
    await write('user', user.toJson());
  }

  Future<void> clearUser() async {
    await remove('user');
    await remove('token');
  }

  // Cart specific methods
  // Future<void> saveCart(List<CartItemModel> items) async {
  //   final itemsJson = items.map((item) => item.toJson()).toList();
  //   await write('cart', itemsJson);
  // }

  // Future<List<CartItemModel>> getCart() async {
  //   final itemsJson = await read<List>('cart');
  //   if (itemsJson == null) return [];
  //   return itemsJson.map((item) => CartItemModel.fromJson(item)).toList();
  // }
}
