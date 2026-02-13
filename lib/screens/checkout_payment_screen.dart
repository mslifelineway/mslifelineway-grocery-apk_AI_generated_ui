import 'package:flutter/material.dart';

class CheckoutPaymentScreen extends StatefulWidget {
  const CheckoutPaymentScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  State<CheckoutPaymentScreen> createState() => _CheckoutPaymentScreenState();
}

class _CheckoutPaymentScreenState extends State<CheckoutPaymentScreen> {
  int _selectedPaymentIndex = 0;

  final List<Map<String, String>> _paymentMethods = [
    {'method': 'Credit Card', 'detail': 'Visa ****1234', 'icon': 'credit_card'},
    {'method': 'PayPal', 'detail': '', 'icon': 'paypal'},
    {'method': 'Cash on Delivery', 'detail': '', 'icon': 'cash'},
    {'method': 'Apple Pay', 'detail': '', 'icon': 'apple'},
    {'method': 'Google Pay', 'detail': '', 'icon': 'google'},
  ];

  IconData _getPaymentIcon(String iconType) {
    switch (iconType) {
      case 'credit_card':
        return Icons.credit_card;
      case 'paypal':
        return Icons.payment;
      case 'cash':
        return Icons.money;
      case 'apple':
        return Icons.apple;
      case 'google':
        return Icons.g_mobiledata;
      default:
        return Icons.payment;
    }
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
                          const Text('Select Payment Method', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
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
                          // Payment method cards
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _paymentMethods.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (context, i) {
                              final method = _paymentMethods[i];
                              return GestureDetector(
                                onTap: () => setState(() => _selectedPaymentIndex = i),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: _selectedPaymentIndex == i ? CheckoutPaymentScreen.primaryGreen : const Color(0xFFE0E0E0),
                                      width: _selectedPaymentIndex == i ? 2 : 1,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Radio(
                                        value: i,
                                        groupValue: _selectedPaymentIndex,
                                        onChanged: (v) => setState(() => _selectedPaymentIndex = v ?? 0),
                                        fillColor: MaterialStateProperty.all(CheckoutPaymentScreen.primaryGreen),
                                      ),
                                      const SizedBox(width: 12),
                                      Icon(_getPaymentIcon(method['icon'] ?? ''), size: 28, color: CheckoutPaymentScreen.primaryGreen),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(method['method'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                                            if ((method['detail'] ?? '').isNotEmpty) ...[
                                              const SizedBox(height: 4),
                                              Text(method['detail'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                            ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20),
                          // Add New Card button
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: CheckoutPaymentScreen.primaryGreen),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Add New Card', style: TextStyle(color: CheckoutPaymentScreen.primaryGreen)),
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Continue button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CheckoutPaymentScreen.primaryGreen,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Continue to Review', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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
}
