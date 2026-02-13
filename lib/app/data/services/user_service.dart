// lib/app/data/services/user_service.dart

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/models/user_model.dart';

class UserService extends GetxService {
  final GetStorage _storage = Get.find();

  Future<UserModel?> getCurrentUser() async {
    try {
      final userJson = _storage.read<Map<String, dynamic>>('user');
      if (userJson == null) return null;

      return UserModel.fromJson(userJson);
    } catch (e) {
      return null;
    }
  }
}
