import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/address_model.dart';
import 'package:grocery_app/app/data/models/cart_item_model.dart';
import 'package:grocery_app/app/data/services/address_service.dart';
import 'package:grocery_app/app/data/services/cart_service.dart';
import 'package:grocery_app/app/data/services/order_service.dart';
import 'package:grocery_app/app/presentation/widgets/address_card.dart';
import 'package:grocery_app/app/presentation/widgets/custom_button.dart';
import 'package:iconsax/iconsax.dart';

class CheckoutScreen extends StatelessWidget {
  CheckoutScreen({super.key});

  final CheckoutController controller = Get.put(CheckoutController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : Stepper(
                currentStep: controller.currentStep.value,
                onStepContinue: controller.continueToNextStep,
                onStepCancel: controller.goToPreviousStep,
                onStepTapped: (step) => controller.currentStep.value = step,
                steps: [
                  Step(
                    title: const Text('Delivery Address'),
                    content: _buildAddressStep(),
                    isActive: controller.currentStep.value == 0,
                    state: controller.currentStep.value > 0
                        ? StepState.complete
                        : StepState.indexed,
                  ),
                  Step(
                    title: const Text('Delivery Time'),
                    content: _buildDeliveryTimeStep(),
                    isActive: controller.currentStep.value == 1,
                    state: controller.currentStep.value > 1
                        ? StepState.complete
                        : StepState.indexed,
                  ),
                  Step(
                    title: const Text('Payment'),
                    content: _buildPaymentStep(),
                    isActive: controller.currentStep.value == 2,
                    state: controller.currentStep.value > 2
                        ? StepState.complete
                        : StepState.indexed,
                  ),
                  Step(
                    title: const Text('Review'),
                    content: _buildReviewStep(),
                    isActive: controller.currentStep.value == 3,
                  ),
                ],
                controlsBuilder: (context, details) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 20),
                    child: Row(
                      children: [
                        if (details.currentStep > 0)
                          OutlinedButton(
                            onPressed: details.onStepCancel,
                            child: const Text('Back'),
                          ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: CustomButton(
                            onPressed: details.onStepContinue,
                            label: details.currentStep == 3
                                ? 'Place Order'
                                : 'Continue',
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }

  Widget _buildAddressStep() {
    return Obx(
      () => Column(
        children: [
          ...controller.addresses.map((address) {
            return AddressCard(
              address: address,
              isSelected: controller.selectedAddressId.value == address.id,
              onSelect: () {
                controller.selectedAddressId.value = address.id;
              },
              onEdit: () {
                Get.toNamed(
                  AppRoutes.editAddress,
                  arguments: {'address': address},
                );
              },
            );
          }),
          const SizedBox(height: 16),
          OutlinedButton.icon(
            icon: const Icon(Iconsax.add),
            label: const Text('Add New Address'),
            onPressed: () {
              Get.toNamed(AppRoutes.addAddress);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDeliveryTimeStep() {
    return Column(
      children: [
        const SizedBox(height: 16),
        Text(
          'Select Delivery Slot',
          style: Get.textTheme.headlineSmall!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Obx(
          () => Column(
            children: controller.deliverySlots.map((slot) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: controller.selectedSlotId.value == slot.id
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : null,
                child: ListTile(
                  leading: const Icon(Iconsax.clock),
                  title: Text(slot.timeRange),
                  subtitle: Text(
                    slot.description,
                    style: TextStyle(color: AppColors.grey),
                  ),
                  trailing: controller.selectedSlotId.value == slot.id
                      ? const Icon(Iconsax.tick_circle, color: Colors.green)
                      : null,
                  onTap: () {
                    controller.selectedSlotId.value = slot.id;
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildPaymentStep() {
    return Column(
      children: [
        const SizedBox(height: 16),
        Text(
          'Select Payment Method',
          style: Get.textTheme.headlineSmall!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Obx(
          () => Column(
            children: controller.paymentMethods.map((method) {
              return Card(
                margin: const EdgeInsets.only(bottom: 12),
                color: controller.selectedPaymentMethodId.value == method.id
                    ? AppColors.primary.withValues(alpha: 0.1)
                    : null,
                child: ListTile(
                  leading: Icon(method.icon),
                  title: Text(method.name),
                  subtitle: Text(
                    method.description,
                    style: TextStyle(color: AppColors.grey),
                  ),
                  trailing:
                      controller.selectedPaymentMethodId.value == method.id
                      ? const Icon(Iconsax.tick_circle, color: Colors.green)
                      : null,
                  onTap: () {
                    controller.selectedPaymentMethodId.value = method.id;
                  },
                ),
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        // Order summary
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Order Summary',
                  style: Get.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 16),
                _buildReviewRow('Items Total', controller.subtotal.value),
                _buildReviewRow('Delivery', controller.deliveryFee.value),
                _buildReviewRow('Tax', controller.tax.value),
                const Divider(),
                _buildReviewRow(
                  'Total Amount',
                  controller.total.value,
                  isTotal: true,
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 20),

        // Delivery details
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Delivery Details',
                  style: Get.textTheme.headlineSmall!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Obx(() {
                  final address = controller.selectedAddress;
                  return address != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              address.label,
                              style: Get.textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(address.fullAddress),
                            Text(address.phoneNumber),
                          ],
                        )
                      : const Text('No address selected');
                }),
                const SizedBox(height: 12),
                Obx(() {
                  final slot = controller.selectedSlot;
                  return slot != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Delivery Time',
                              style: Get.textTheme.bodySmall!.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(slot.timeRange),
                            Text(
                              slot.description,
                              style: TextStyle(color: AppColors.grey),
                            ),
                          ],
                        )
                      : const Text('No delivery slot selected');
                }),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReviewRow(String label, double value, {bool isTotal = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isTotal
                ? Get.textTheme.bodySmall!.copyWith(fontWeight: FontWeight.bold)
                : Get.textTheme.bodyLarge,
          ),
          Text(
            '\$${value.toStringAsFixed(2)}',
            style: isTotal
                ? Get.textTheme.headlineSmall!.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.bold,
                  )
                : Get.textTheme.bodyLarge,
          ),
        ],
      ),
    );
  }
}

// Controller
class CheckoutController extends GetxController {
  final currentStep = 0.obs;
  final isLoading = false.obs;
  final selectedAddressId = ''.obs;
  final selectedSlotId = ''.obs;
  final selectedPaymentMethodId = ''.obs;

  final addresses = <AddressModel>[].obs;
  final deliverySlots = <DeliverySlot>[].obs;
  final paymentMethods = <PaymentMethod>[].obs;

  final subtotal = 0.0.obs;
  final deliveryFee = 0.0.obs;
  final tax = 0.0.obs;
  final total = 0.0.obs;

  final AddressService _addressService = Get.find();
  final OrderService _orderService = Get.find();
  final CartService _cartService = Get.find();

  @override
  void onInit() {
    super.onInit();
    loadData();
    calculateTotals();
  }

  Future<void> loadData() async {
    isLoading.value = true;

    try {
      await Future.wait([
        _loadAddresses(),
        _loadDeliverySlots(),
        _loadPaymentMethods(),
      ]);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load checkout data');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> _loadAddresses() async {
    try {
      final addressesList = await _addressService.getAddresses();
      addresses.assignAll(addressesList);

      // Select default address
      final defaultAddress = addresses.firstWhereOrNull(
        (address) => address.isDefault,
      );
      if (defaultAddress != null) {
        selectedAddressId.value = defaultAddress.id;
      }
    } catch (e) {
      // Set mock addresses for development
      addresses.assignAll([
        AddressModel(
          id: '1',
          label: 'Home',
          fullAddress: '123 Main St, Apt 4B, New York, NY 10001',
          phoneNumber: '+1 (555) 123-4567',
          isDefault: true,
        ),
        AddressModel(
          id: '2',
          label: 'Office',
          fullAddress: '456 Business Ave, Suite 300, New York, NY 10002',
          phoneNumber: '+1 (555) 987-6543',
          isDefault: false,
        ),
      ]);
      selectedAddressId.value = '1';
    }
  }

  Future<void> _loadDeliverySlots() async {
    try {
      final slots = await _orderService.getDeliverySlots();
      deliverySlots.assignAll(slots);

      // Select first available slot
      if (deliverySlots.isNotEmpty) {
        selectedSlotId.value = deliverySlots.first.id;
      }
    } catch (e) {
      // Set mock delivery slots
      deliverySlots.assignAll([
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
      ]);
      selectedSlotId.value = '1';
    }
  }

  Future<void> _loadPaymentMethods() async {
    try {
      final methods = await _orderService.getPaymentMethods();
      paymentMethods.assignAll(methods);

      // Select first payment method
      if (paymentMethods.isNotEmpty) {
        selectedPaymentMethodId.value = paymentMethods.first.id;
      }
    } catch (e) {
      // Set mock payment methods
      paymentMethods.assignAll([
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
        PaymentMethod(
          id: 'wallet',
          name: 'Wallet',
          description: 'Pay from your wallet',
          icon: Iconsax.wallet,
        ),
      ]);
      selectedPaymentMethodId.value = 'card';
    }
  }

  void calculateTotals() async {
    try {
      final cartItems = await _cartService.getCartItems();

      subtotal.value = cartItems.fold(
        0.0,
        (sum, item) => sum + (item.price * item.quantity),
      );

      deliveryFee.value = subtotal.value > 50 ? 0 : 5.99;
      tax.value = subtotal.value * 0.08; // 8% tax
      total.value = subtotal.value + deliveryFee.value + tax.value;
    } catch (e) {
      // Set default values
      subtotal.value = 0;
      deliveryFee.value = 0;
      tax.value = 0;
      total.value = 0;
    }
  }

  void continueToNextStep() {
    if (currentStep.value < 3) {
      currentStep.value++;
    } else {
      placeOrder();
    }
  }

  void goToPreviousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
    } else {
      Get.back();
    }
  }

  Future<void> placeOrder() async {
    isLoading.value = true;

    try {
      // Validate all selections
      if (selectedAddressId.isEmpty) {
        throw Exception('Please select a delivery address');
      }
      if (selectedSlotId.isEmpty) {
        throw Exception('Please select a delivery time');
      }
      if (selectedPaymentMethodId.isEmpty) {
        throw Exception('Please select a payment method');
      }

      // Get cart items
      final cartItems = await _cartService.getCartItems();

      // Create order
      final order = OrderModel(
        id: '',
        items: cartItems,
        addressId: selectedAddressId.value,
        deliverySlotId: selectedSlotId.value,
        paymentMethodId: selectedPaymentMethodId.value,
        subtotal: subtotal.value,
        deliveryFee: deliveryFee.value,
        tax: tax.value,
        total: total.value,
        status: OrderStatus.pending,
        createdAt: DateTime.now(),
      );

      final success = await _orderService.placeOrder(order);

      if (success) {
        // Clear cart
        await _cartService.clearCart();

        Get.offNamed(AppRoutes.orderConfirmation, arguments: {'order': order});

        Get.snackbar(
          'Success',
          'Order placed successfully!',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        throw Exception('Failed to place order');
      }
    } catch (e) {
      Get.snackbar(
        'Error',
        e.toString(),
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  AddressModel? get selectedAddress {
    return addresses.firstWhereOrNull(
      (address) => address.id == selectedAddressId.value,
    );
  }

  DeliverySlot? get selectedSlot {
    return deliverySlots.firstWhereOrNull(
      (slot) => slot.id == selectedSlotId.value,
    );
  }

  PaymentMethod? get selectedPaymentMethod {
    return paymentMethods.firstWhereOrNull(
      (method) => method.id == selectedPaymentMethodId.value,
    );
  }
}

// Models for checkout
class DeliverySlot {
  final String id;
  final String timeRange;
  final String description;

  DeliverySlot({
    required this.id,
    required this.timeRange,
    required this.description,
  });
}

class PaymentMethod {
  final String id;
  final String name;
  final String description;
  final IconData icon;

  PaymentMethod({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
  });
}

class OrderModel {
  final String id;
  final List<CartItemModel> items;
  final String addressId;
  final String deliverySlotId;
  final String paymentMethodId;
  final double subtotal;
  final double deliveryFee;
  final double tax;
  final double total;
  final OrderStatus status;
  final DateTime createdAt;

  OrderModel({
    required this.id,
    required this.items,
    required this.addressId,
    required this.deliverySlotId,
    required this.paymentMethodId,
    required this.subtotal,
    required this.deliveryFee,
    required this.tax,
    required this.total,
    required this.status,
    required this.createdAt,
  });
}

enum OrderStatus {
  pending,
  confirmed,
  processing,
  shipped,
  delivered,
  cancelled,
}
