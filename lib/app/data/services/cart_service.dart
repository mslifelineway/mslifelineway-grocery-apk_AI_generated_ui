import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:grocery_app/app/data/models/cart_item_model.dart';

class CartService extends GetxService {
  final GetStorage _storage = GetStorage();
  static const String _cartKey = 'user_cart';
  static const String _guestCartKey = 'guest_cart';
  static const String _savedItemsKey = 'saved_items';

  // ============ Get Cart Items ============
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final cartJson = _storage.read<List>(_cartKey) ?? [];
      return cartJson.map((item) => CartItemModel.fromJson(item)).toList();
    } catch (e) {
      print('Error getting cart items: $e');
      return [];
    }
  }

  // ============ Get Guest Cart Items ============
  Future<List<CartItemModel>> getGuestCartItems() async {
    try {
      final cartJson = _storage.read<List>(_guestCartKey) ?? [];
      return cartJson.map((item) => CartItemModel.fromJson(item)).toList();
    } catch (e) {
      return [];
    }
  }

  // ============ Add to Cart ============
  Future<bool> addToCart(CartItemModel item) async {
    try {
      final items = await getCartItems();

      // Check if item exists
      final existingIndex = items.indexWhere(
        (i) => i.productId == item.productId && i.unitId == item.unitId,
      );

      if (existingIndex != -1) {
        // Update quantity
        items[existingIndex] = items[existingIndex].copyWith(
          quantity: items[existingIndex].quantity + item.quantity,
        );
      } else {
        // Add new item
        items.add(item);
      }

      // Save to storage
      await _storage.write(_cartKey, items.map((i) => i.toJson()).toList());

      return true;
    } catch (e) {
      print('Error adding to cart: $e');
      return false;
    }
  }

  // ============ Update Quantity ============
  Future<bool> updateQuantity(String itemId, int quantity) async {
    try {
      final items = await getCartItems();
      final index = items.indexWhere((item) => item.id == itemId);

      if (index != -1) {
        items[index] = items[index].copyWith(quantity: quantity);

        await _storage.write(_cartKey, items.map((i) => i.toJson()).toList());

        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // ============ Remove from Cart ============
  Future<bool> removeFromCart(String itemId) async {
    try {
      final items = await getCartItems();
      items.removeWhere((item) => item.id == itemId);

      await _storage.write(_cartKey, items.map((i) => i.toJson()).toList());

      return true;
    } catch (e) {
      return false;
    }
  }

  // ============ Clear Cart ============
  Future<bool> clearCart() async {
    try {
      await _storage.remove(_cartKey);
      return true;
    } catch (e) {
      return false;
    }
  }

  // ============ Clear Guest Cart ============
  Future<bool> clearGuestCart() async {
    try {
      await _storage.remove(_guestCartKey);
      return true;
    } catch (e) {
      return false;
    }
  }

  // ============ Get Cart Count ============
  Future<int> getCartCount() async {
    try {
      final items = await getCartItems();
      // FIX: Explicitly type the fold operation
      return items.fold<int>(0, (sum, item) => sum + item.quantity);
    } catch (e) {
      return 0;
    }
  }

  // ============ Check Stock Availability ============
  Future<bool> checkStockAvailability(String productId, int quantity) async {
    return true;
  }

  // ============ Apply Coupon ============
  Future<double> applyCoupon(String couponCode) async {
    if (couponCode == 'SAVE10' || couponCode == 'WELCOME20') {
      return 0.1;
    }
    return 0.0;
  }

  // ============ Save for Later ============
  Future<bool> saveForLater(String itemId) async {
    try {
      final items = await getCartItems();
      final index = items.indexWhere((item) => item.id == itemId);

      if (index != -1) {
        final savedItems = await getSavedItems();
        savedItems.add(items[index]);
        await _storage.write(
          _savedItemsKey,
          savedItems.map((i) => i.toJson()).toList(),
        );

        items.removeAt(index);
        await _storage.write(_cartKey, items.map((i) => i.toJson()).toList());

        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // ============ Get Saved Items ============
  Future<List<CartItemModel>> getSavedItems() async {
    try {
      final savedJson = _storage.read<List>(_savedItemsKey) ?? [];
      return savedJson.map((item) => CartItemModel.fromJson(item)).toList();
    } catch (e) {
      return [];
    }
  }

  // ============ Move to Cart ============
  Future<bool> moveToCart(String itemId) async {
    try {
      final savedItems = await getSavedItems();
      final index = savedItems.indexWhere((item) => item.id == itemId);

      if (index != -1) {
        final item = savedItems[index];
        await addToCart(item);

        savedItems.removeAt(index);
        await _storage.write(
          _savedItemsKey,
          savedItems.map((i) => i.toJson()).toList(),
        );

        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }
}
