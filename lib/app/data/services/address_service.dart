// lib/app/data/services/address_service.dart

import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/models/address_model.dart';
import 'package:grocery_app/app/data/services/api_service.dart';

class AddressService extends GetxService {
  final ApiService _api = Get.find();
  final GetStorage _storage = Get.find();

  Future<List<AddressModel>> getAddresses() async {
    try {
      final response = await _api.getRequest(
        '/addresses',
        decoder: (data) {
          final List addresses = data['addresses'];
          return addresses.map((a) => AddressModel.fromJson(a)).toList();
        },
      );

      if (response.success) {
        return response.data ?? [];
      }
      return [];
    } catch (e) {
      return _getLocalAddresses();
    }
  }

  Future<List<AddressModel>> _getLocalAddresses() async {
    final addressesJson = _storage.read<List>('local_addresses');
    if (addressesJson == null) return [];

    return addressesJson.map((a) => AddressModel.fromJson(a)).toList();
  }
}
