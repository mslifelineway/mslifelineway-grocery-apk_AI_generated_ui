// lib/app/data/services/order_service.dart

import 'package:get/get.dart';
import 'package:grocery_app/app/data/services/api_service.dart';
import 'package:grocery_app/app/presentation/screens/checkout/checkout_screen.dart';
import 'package:iconsax/iconsax.dart';

class OrderService extends GetxService {
  final ApiService _api = Get.find();

  Future<List<DeliverySlot>> getDeliverySlots() async {
    // Mock implementation
    return [
      DeliverySlot(
        id: '1',
        timeRange: '9:00 AM - 12:00 PM',
        description: 'Morning delivery',
      ),
      DeliverySlot(
        id: '2',
        timeRange: '12:00 PM - 3:00 PM',
        description: 'Afternoon delivery',
      ),
      DeliverySlot(
        id: '3',
        timeRange: '3:00 PM - 6:00 PM',
        description: 'Evening delivery',
      ),
    ];
  }

  Future<List<PaymentMethod>> getPaymentMethods() async {
    // Mock implementation
    return [
      PaymentMethod(
        id: 'card',
        name: 'Credit/Debit Card',
        description: 'Pay with your card',
        icon: Iconsax.card,
      ),
      PaymentMethod(
        id: 'cod',
        name: 'Cash on Delivery',
        description: 'Pay when you receive',
        icon: Iconsax.money,
      ),
    ];
  }

  Future<bool> placeOrder(OrderModel order) async {
    try {
      final response = await _api.postRequest('/orders', {
        'address_id': order.addressId,
        'delivery_slot_id': order.deliverySlotId,
        'payment_method_id': order.paymentMethodId,
      });

      return response.success;
    } catch (e) {
      return false;
    }
  }
}
