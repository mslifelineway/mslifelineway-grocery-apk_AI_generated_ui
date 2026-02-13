import 'package:flutter/material.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final List<Map<String, dynamic>> _items = List.generate(
    3,
    (i) => {
      'id': i,
      'name': 'Product ${i + 1}',
      'price': 4.33, // sample price
      'image': 'https://via.placeholder.com/80.png?text=Item${i + 1}',
      'qty': (i + 1),
    },
  );

  double get _subtotal => _items.fold(0.0, (s, it) => s + (it['price'] as double) * (it['qty'] as int));

  @override
  Widget build(BuildContext context) {
    final delivery = 2.99;
    final total = _subtotal + delivery;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Center(
        child: SizedBox(
          width: 375,
          height: 812,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Container(
              color: Colors.white,
              child: Column(
                children: [
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      child: Row(
                        children: [
                          const Text('My Cart', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)),
                          const Spacer(),
                          TextButton(onPressed: () {}, child: const Text('Edit')),
                        ],
                      ),
                    ),
                  ),

                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: ListView.separated(
                        itemCount: _items.length + 1,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, index) {
                          if (index < _items.length) {
                            final item = _items[index];
                            return _buildCartRow(item);
                          }

                          // Order summary section
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFF9F9F9),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    _summaryRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}'),
                                    const SizedBox(height: 8),
                                    _summaryRow('Delivery', '\$${delivery.toStringAsFixed(2)}'),
                                    const Divider(height: 20),
                                    _summaryRow('Total', '\$${total.toStringAsFixed(2)}', isTotal: true),
                                  ],
                                ),
                              ),

                              const SizedBox(height: 16),

                              SizedBox(
                                height: 48,
                                child: ElevatedButton(
                                  onPressed: () {},
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: CartScreen.primaryGreen,
                                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                  ),
                                  child: const Text('Proceed to Checkout', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                ),
                              ),

                              const SizedBox(height: 12),
                              Center(child: TextButton(onPressed: () {}, child: const Text('Continue Shopping'))),
                              const SizedBox(height: 80),
                            ],
                          );
                        },
                      ),
                    ),
                  ),

                  // Bottom navigation
                  Container(
                    height: 72,
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    decoration: const BoxDecoration(
                      border: Border(top: BorderSide(color: Color(0xFFECECEC))),
                      color: Colors.white,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _navItem(Icons.home, 'Home', false),
                        _navItem(Icons.shopping_cart, 'Cart', true),
                        _navItem(Icons.receipt_long, 'Orders', false),
                        _navItem(Icons.person_outline, 'Profile', false),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCartRow(Map<String, dynamic> item) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.02), offset: Offset(0, 2), blurRadius: 6)],
      ),
      child: Row(
        children: [
          // Image 80x80
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.network(
              item['image'] as String,
              width: 80,
              height: 80,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 6),
                Text('\$${(item['price'] as double).toStringAsFixed(2)} each', style: const TextStyle(color: Colors.black54)),
                const SizedBox(height: 12),
                Row(
                  children: [
                    // Quantity stepper
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE0E0E0))),
                      child: Row(
                        children: [
                          IconButton(
                            onPressed: () => setState(() => item['qty'] = (item['qty'] as int) > 1 ? (item['qty'] as int) - 1 : 1),
                            icon: const Icon(Icons.remove),
                            iconSize: 18,
                          ),
                          Text('${item['qty']}', style: const TextStyle(fontWeight: FontWeight.w600)),
                          IconButton(
                            onPressed: () => setState(() => item['qty'] = (item['qty'] as int) + 1),
                            icon: const Icon(Icons.add),
                            iconSize: 18,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 12),
                    // Remove button
                    TextButton(onPressed: () => setState(() => _items.remove(item)), child: const Text('Remove')),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _summaryRow(String label, String value, {bool isTotal = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500)),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500)),
        ],
      );

  Widget _navItem(IconData icon, String label, bool active) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? CartScreen.primaryGreen : Colors.black54),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: active ? CartScreen.primaryGreen : Colors.black54, fontSize: 12)),
        ],
      );
}
