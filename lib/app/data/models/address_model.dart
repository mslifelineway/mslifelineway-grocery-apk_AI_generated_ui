// lib/app/data/models/address_model.dart

class AddressModel {
  final String id;
  final String label;
  final String fullAddress;
  final String phoneNumber;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.label,
    required this.fullAddress,
    required this.phoneNumber,
    required this.isDefault,
  });

  factory AddressModel.fromJson(Map<String, dynamic> json) {
    return AddressModel(
      id: json['id'],
      label: json['label'],
      fullAddress: json['full_address'],
      phoneNumber: json['phone_number'],
      isDefault: json['is_default'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'label': label,
      'full_address': fullAddress,
      'phone_number': phoneNumber,
      'is_default': isDefault,
    };
  }
}
