import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/data/models/cart_item_model.dart';
import 'package:grocery_app/app/data/services/cart_service.dart';

class CartController extends GetxController {
  final cartItems = <CartItemModel>[].obs;
  final subtotal = 0.0.obs;
  final deliveryFee = 0.0.obs;
  final tax = 0.0.obs;
  final total = 0.0.obs;
  final isLoading = false.obs;
  final cartCount = 0.obs;

  final CartService _cartService = Get.find();

  @override
  void onInit() {
    super.onInit();
    loadCart();
  }

  // ============ Load Cart ============
  Future<void> loadCart() async {
    isLoading.value = true;

    try {
      final items = await _cartService.getCartItems();
      cartItems.assignAll(items);
      calculateTotals();
      await updateCartCount(); // Await this
    } catch (e) {
      print('Error loading cart: $e');
      Get.snackbar(
        'Error',
        'Failed to load cart',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  // ============ Add to Cart ============
  Future<bool> addToCart(CartItemModel item) async {
    isLoading.value = true;

    try {
      // Check if item already exists in cart
      final existingItemIndex = cartItems.indexWhere(
        (cartItem) =>
            cartItem.productId == item.productId &&
            cartItem.unitId == item.unitId,
      );

      if (existingItemIndex != -1) {
        // Update quantity if item exists
        final existingItem = cartItems[existingItemIndex];
        final newQuantity = existingItem.quantity + item.quantity;
        final success = await _cartService.updateQuantity(
          existingItem.id,
          newQuantity,
        );

        if (success) {
          cartItems[existingItemIndex] = existingItem.copyWith(
            quantity: newQuantity,
          );
        }
      } else {
        // Add new item
        final success = await _cartService.addToCart(item);

        if (success) {
          cartItems.add(item);
        }
      }

      calculateTotals();
      await updateCartCount(); // Await this

      return true;
    } catch (e) {
      print('Error adding to cart: $e');
      return false;
    } finally {
      isLoading.value = false;
    }
  }

  // ============ Update Quantity ============
  Future<void> updateQuantity(String itemId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(itemId);
      return;
    }

    try {
      final success = await _cartService.updateQuantity(itemId, quantity);

      if (success) {
        final index = cartItems.indexWhere((item) => item.id == itemId);
        if (index != -1) {
          cartItems[index] = cartItems[index].copyWith(quantity: quantity);
          calculateTotals();
          await updateCartCount(); // Await this
        }
      }
    } catch (e) {
      print('Error updating quantity: $e');
      Get.snackbar(
        'Error',
        'Failed to update quantity',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  // ============ Remove from Cart ============
  Future<void> removeFromCart(String itemId) async {
    try {
      final success = await _cartService.removeFromCart(itemId);

      if (success) {
        cartItems.removeWhere((item) => item.id == itemId);
        calculateTotals();
        await updateCartCount(); // Await this

        Get.snackbar(
          'Removed',
          'Item removed from cart',
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      print('Error removing from cart: $e');
      Get.snackbar(
        'Error',
        'Failed to remove item',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  // ============ Clear Cart ============
  Future<void> clearCart() async {
    try {
      final success = await _cartService.clearCart();

      if (success) {
        cartItems.clear();
        calculateTotals();
        await updateCartCount(); // Await this

        Get.snackbar(
          'Cart Cleared',
          'All items have been removed from your cart',
          snackPosition: SnackPosition.TOP,
        );
      }
    } catch (e) {
      print('Error clearing cart: $e');
      Get.snackbar(
        'Error',
        'Failed to clear cart',
        snackPosition: SnackPosition.TOP,
      );
    }
  }

  // ============ Calculate Totals ============
  void calculateTotals() {
    subtotal.value = cartItems.fold(
      0.0,
      (sum, item) => sum + (item.price * item.quantity),
    );

    // Free delivery on orders above $50
    deliveryFee.value = subtotal.value > 50 ? 0 : 5.99;

    // 8% tax
    tax.value = subtotal.value * 0.08;

    total.value = subtotal.value + deliveryFee.value + tax.value;
  }

  // ============ Update Cart Count ============
  Future<void> updateCartCount() async {
    final count = await _cartService.getCartCount();
    cartCount.value = count;
  }

  // ============ Get Cart Item Count ============
  Future<int> getCartCount() async {
    try {
      return await _cartService.getCartCount();
    } catch (e) {
      return 0;
    }
  }

  // ============ Check if Item in Cart ============
  bool isInCart(String productId) {
    return cartItems.any((item) => item.productId == productId);
  }

  // ============ Get Cart Item Quantity ============
  int getItemQuantity(String productId) {
    final item = cartItems.firstWhereOrNull(
      (item) => item.productId == productId,
    );
    return item?.quantity ?? 0;
  }

  // ============ Apply Coupon ============
  Future<bool> applyCoupon(String couponCode) async {
    try {
      final discount = await _cartService.applyCoupon(couponCode);

      if (discount > 0) {
        // Apply discount to total
        total.value = total.value - (subtotal.value * discount);

        Get.snackbar(
          'Coupon Applied',
          'You saved \$${(subtotal.value * discount).toStringAsFixed(2)}',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
        return true;
      }

      Get.snackbar(
        'Invalid Coupon',
        'The coupon code is invalid or expired',
        snackPosition: SnackPosition.TOP,
      );
      return false;
    } catch (e) {
      return false;
    }
  }

  // ============ Validate Stock ============
  Future<bool> validateStock() async {
    try {
      for (var item in cartItems) {
        final isAvailable = await _cartService.checkStockAvailability(
          item.productId,
          item.quantity,
        );

        if (!isAvailable) {
          Get.snackbar(
            'Out of Stock',
            '${item.productName} is no longer available in the requested quantity',
            snackPosition: SnackPosition.TOP,
          );
          return false;
        }
      }
      return true;
    } catch (e) {
      return false;
    }
  }

  // ============ Show Delete Dialog ============
  Future<bool> showDeleteDialog(CartItemModel item) async {
    return await Get.dialog(
      AlertDialog(
        title: const Text('Remove Item'),
        content: Text('Remove ${item.productName} from cart?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(result: false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Get.back(result: true),
            child: const Text('Remove'),
          ),
        ],
      ),
    );
  }

  // ============ Show Clear Cart Dialog ============
  void showClearCartDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Clear Cart'),
        content: const Text('Are you sure you want to clear all items?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              clearCart();
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  // ============ Merge Guest Cart ============
  Future<void> mergeGuestCart(String userId) async {
    try {
      final guestCart = await _cartService.getGuestCartItems();

      for (var item in guestCart) {
        await addToCart(item);
      }

      await _cartService.clearGuestCart();
    } catch (e) {
      print('Error merging guest cart: $e');
    }
  }

  // ============ Get Cart Summary ============
  Map<String, dynamic> getCartSummary() {
    return {
      'items': cartItems.length,
      'subtotal': subtotal.value,
      'delivery': deliveryFee.value,
      'tax': tax.value,
      'total': total.value,
    };
  }

  @override
  void onClose() {
    // Clean up if needed
    super.onClose();
  }
}
