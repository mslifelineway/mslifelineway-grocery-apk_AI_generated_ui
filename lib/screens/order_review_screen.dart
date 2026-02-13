import 'package:flutter/material.dart';

class OrderReviewScreen extends StatefulWidget {
  const OrderReviewScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  State<OrderReviewScreen> createState() => _OrderReviewScreenState();
}

class _OrderReviewScreenState extends State<OrderReviewScreen> {
  final _promoController = TextEditingController();
  double _discount = 0;

  final List<Map<String, dynamic>> _items = [
    {'name': 'Bananas', 'price': 1.99, 'qty': 1},
    {'name': 'Avocado', 'price': 2.99, 'qty': 2},
    {'name': 'Apples', 'price': 3.99, 'qty': 1},
  ];

  double get _subtotal => _items.fold(0.0, (s, it) => s + (it['price'] as double) * (it['qty'] as int));
  double get _delivery => 2.99;
  double get _total => _subtotal - _discount + _delivery;

  void _applyPromo() {
    if (_promoController.text.toLowerCase() == 'save10') {
      setState(() => _discount = _subtotal * 0.1);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Promo code applied!')));
    } else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid promo code')));
    }
  }

  @override
  void dispose() {
    _promoController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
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
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: const Icon(Icons.arrow_back),
                          ),
                          const SizedBox(width: 12),
                          const Text('Order Summary', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Cart items
                          const Text('Items', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 12),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _items.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 8),
                            itemBuilder: (context, i) {
                              final item = _items[i];
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text('${item['name']} x${item['qty']}'),
                                  Text('\$${((item['price'] as double) * (item['qty'] as int)).toStringAsFixed(2)}'),
                                ],
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          const Divider(),
                          const SizedBox(height: 16),
                          // Delivery address
                          const Text('Delivery Address', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(8)),
                            child: const Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text('John Smith', style: TextStyle(fontWeight: FontWeight.w600)),
                                SizedBox(height: 4),
                                Text('123 Main St, Apt 4B, New York, NY 10001', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                SizedBox(height: 4),
                                Text('+1-212-555-0123', style: TextStyle(fontSize: 12, color: Colors.black54)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Payment method
                          const Text('Payment Method', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(8)),
                            child: const Row(
                              children: [
                                Icon(Icons.credit_card, color: OrderReviewScreen.primaryGreen, size: 24),
                                SizedBox(width: 8),
                                Text('Visa ****1234', style: TextStyle(fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          // Promo code
                          const Text('Promo Code', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextField(
                                  controller: _promoController,
                                  decoration: InputDecoration(
                                    hintText: 'Enter code',
                                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                                    isDense: true,
                                    contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              SizedBox(
                                height: 40,
                                child: ElevatedButton(
                                  onPressed: _applyPromo,
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: OrderReviewScreen.primaryGreen,
                                    padding: const EdgeInsets.symmetric(horizontal: 16),
                                  ),
                                  child: const Text('Apply', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 20),
                          // Order breakdown
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(color: const Color(0xFFF9F9F9), borderRadius: BorderRadius.circular(12)),
                            child: Column(
                              children: [
                                _breakdownRow('Subtotal', '\$${_subtotal.toStringAsFixed(2)}'),
                                const SizedBox(height: 8),
                                _breakdownRow('Delivery', '\$${_delivery.toStringAsFixed(2)}'),
                                if (_discount > 0) ...[
                                  const SizedBox(height: 8),
                                  _breakdownRow('Discount', '-\$${_discount.toStringAsFixed(2)}', isDiscount: true),
                                ],
                                const Divider(height: 20),
                                _breakdownRow('Total', '\$${_total.toStringAsFixed(2)}', isTotal: true),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Place order button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: OrderReviewScreen.primaryGreen,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Place Order', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                            ),
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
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

  Widget _breakdownRow(String label, String value, {bool isTotal = false, bool isDiscount = false}) => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500, color: isDiscount ? OrderReviewScreen.primaryGreen : Colors.black87)),
          Text(value, style: TextStyle(fontWeight: isTotal ? FontWeight.w700 : FontWeight.w500, color: isDiscount ? OrderReviewScreen.primaryGreen : Colors.black87)),
        ],
      );
}
