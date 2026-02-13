import 'package:flutter/material.dart';

class CheckoutAddressScreen extends StatefulWidget {
  const CheckoutAddressScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  State<CheckoutAddressScreen> createState() => _CheckoutAddressScreenState();
}

class _CheckoutAddressScreenState extends State<CheckoutAddressScreen> {
  int _selectedAddressIndex = 0;
  String _selectedDeliveryTime = 'Standard (2-3 hours)';
  final _instructionsController = TextEditingController();

  final List<Map<String, String>> _addresses = [
    {
      'name': 'John Smith',
      'address': '123 Main St, Apt 4B, New York, NY 10001',
      'phone': '+1-212-555-0123',
    },
    {
      'name': 'John Smith',
      'address': '456 Oak Ave, Suite 200, New York, NY 10002',
      'phone': '+1-212-555-0456',
    },
  ];

  final List<String> _deliveryTimes = [
    'Express (30 mins)',
    'Standard (2-3 hours)',
    'Scheduled',
  ];

  @override
  void dispose() {
    _instructionsController.dispose();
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
                          const Text('Select Delivery Address', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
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
                          // Address cards
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: _addresses.length,
                            separatorBuilder: (_, __) => const SizedBox(height: 12),
                            itemBuilder: (context, i) {
                              final addr = _addresses[i];
                              return GestureDetector(
                                onTap: () => setState(() => _selectedAddressIndex = i),
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: _selectedAddressIndex == i ? CheckoutAddressScreen.primaryGreen : const Color(0xFFE0E0E0),
                                      width: _selectedAddressIndex == i ? 2 : 1,
                                    ),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Row(
                                    children: [
                                      Radio(
                                        value: i,
                                        groupValue: _selectedAddressIndex,
                                        onChanged: (v) => setState(() => _selectedAddressIndex = v ?? 0),
                                        fillColor: MaterialStateProperty.all(CheckoutAddressScreen.primaryGreen),
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Text(addr['name'] ?? '', style: const TextStyle(fontWeight: FontWeight.w600)),
                                            const SizedBox(height: 6),
                                            Text(
                                              addr['address'] ?? '',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: const TextStyle(fontSize: 12, color: Colors.black54),
                                            ),
                                            const SizedBox(height: 6),
                                            Text(addr['phone'] ?? '', style: const TextStyle(fontSize: 12, color: Colors.black54)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 16),
                          // Add New Address button
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: const BorderSide(color: CheckoutAddressScreen.primaryGreen),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Add New Address', style: TextStyle(color: CheckoutAddressScreen.primaryGreen)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Delivery time selector
                          const Text('Delivery Time', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          DropdownButtonFormField<String>(
                            value: _selectedDeliveryTime,
                            items: _deliveryTimes.map((t) => DropdownMenuItem(value: t, child: Text(t))).toList(),
                            onChanged: (v) => setState(() => _selectedDeliveryTime = v ?? ''),
                            decoration: InputDecoration(
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 20),
                          // Delivery instructions
                          const Text('Delivery Instructions (Optional)', style: TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 8),
                          TextField(
                            controller: _instructionsController,
                            maxLines: 4,
                            decoration: InputDecoration(
                              hintText: 'Add any special instructions...',
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                              isDense: true,
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Continue button
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: CheckoutAddressScreen.primaryGreen,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              child: const Text('Continue to Payment', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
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
