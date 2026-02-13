import 'package:flutter/material.dart';

class LiveTrackingScreen extends StatelessWidget {
  const LiveTrackingScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  Widget build(BuildContext context) {
    final statuses = [
      {'label': 'Ordered', 'completed': true},
      {'label': 'Confirmed', 'completed': true},
      {'label': 'Processing', 'completed': true},
      {'label': 'On the way', 'completed': false, 'active': true},
      {'label': 'Delivered', 'completed': false},
    ];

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
                          const Text('Order Tracking', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Map view (300px)
                          Container(
                            width: double.infinity,
                            height: 300,
                            color: const Color(0xFFE8F5E9),
                            child: Stack(
                              children: [
                                // Placeholder map
                                Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: const [
                                      Icon(Icons.map, size: 64, color: primaryGreen),
                                      SizedBox(height: 8),
                                      Text('Map View', style: TextStyle(color: Colors.black54)),
                                    ],
                                  ),
                                ),
                                // Driver marker
                                Positioned(
                                  top: 80,
                                  left: 140,
                                  child: Container(
                                    width: 40,
                                    height: 40,
                                    decoration: const BoxDecoration(color: primaryGreen, shape: BoxShape.circle),
                                    child: const Icon(Icons.directions_bike, color: Colors.white),
                                  ),
                                ),
                                // ETA badge
                                Positioned(
                                  top: 12,
                                  right: 12,
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(8),
                                      boxShadow: const [BoxShadow(color: Color.fromRGBO(0, 0, 0, 0.1), blurRadius: 4)],
                                    ),
                                    child: const Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        Text('ETA', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                        Text('15-20 min', style: TextStyle(fontWeight: FontWeight.w600, color: primaryGreen)),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Order status timeline
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Order Status', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                const SizedBox(height: 12),
                                ListView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: statuses.length,
                                  itemBuilder: (context, i) {
                                    final status = statuses[i];
                                    final completed = status['completed'] as bool;
                                    final active = status['active'] as bool? ?? false;
                                    final label = status['label'] as String;

                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 16),
                                      child: Row(
                                        children: [
                                          Column(
                                            children: [
                                              Container(
                                                width: 32,
                                                height: 32,
                                                decoration: BoxDecoration(
                                                  color: completed || active ? primaryGreen : const Color(0xFFE0E0E0),
                                                  shape: BoxShape.circle,
                                                  border: active ? Border.all(color: primaryGreen, width: 2) : null,
                                                ),
                                                child: Icon(
                                                  completed ? Icons.check : Icons.circle,
                                                  size: 16,
                                                  color: completed || active ? Colors.white : Colors.black54,
                                                ),
                                              ),
                                              if (i < statuses.length - 1)
                                                Container(
                                                  width: 2,
                                                  height: 30,
                                                  color: completed ? primaryGreen : const Color(0xFFE0E0E0),
                                                ),
                                            ],
                                          ),
                                          const SizedBox(width: 12),
                                          Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                label,
                                                style: TextStyle(
                                                  fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                                                  color: active ? primaryGreen : Colors.black87,
                                                ),
                                              ),
                                              if (active)
                                                Text(
                                                  'Currently in progress',
                                                  style: TextStyle(fontSize: 12, color: Colors.black54),
                                                ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 16),

                          // Order details
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('Order Details', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF9F9F9),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text('Order #12345', style: TextStyle(fontWeight: FontWeight.w600)),
                                          Text(
                                            'Total: \$15.96',
                                            style: const TextStyle(fontWeight: FontWeight.w600, color: primaryGreen),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      const Text('Items:', style: TextStyle(fontWeight: FontWeight.w500)),
                                      const SizedBox(height: 8),
                                      const Text('• Bananas (1kg) x1', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                      const Text('• Avocado x2', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                      const Text('• Apples (3 lbs) x1', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                      const SizedBox(height: 12),
                                      const Text('Address:', style: TextStyle(fontWeight: FontWeight.w500)),
                                      const SizedBox(height: 4),
                                      const Text(
                                        '123 Main St, Apt 4B, New York, NY 10001',
                                        style: TextStyle(fontSize: 12, color: Colors.black54),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 16),
                                // Contact Driver button
                                SizedBox(
                                  width: double.infinity,
                                  child: ElevatedButton.icon(
                                    icon: const Icon(Icons.call),
                                    label: const Text('Contact Driver'),
                                    onPressed: () {},
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: primaryGreen,
                                      padding: const EdgeInsets.symmetric(vertical: 12),
                                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 24),
                              ],
                            ),
                          ),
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
