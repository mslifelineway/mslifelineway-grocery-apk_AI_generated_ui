import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  Widget build(BuildContext context) {
    final menuItems = [
      {'icon': Icons.shopping_bag, 'label': 'My Orders', 'badge': '2'},
      {'icon': Icons.location_on, 'label': 'My Addresses', 'badge': null},
      {'icon': Icons.credit_card, 'label': 'Payment Methods', 'badge': null},
      {'icon': Icons.notifications, 'label': 'Notifications', 'badge': null},
      {'icon': Icons.help, 'label': 'Help & Support', 'badge': null},
      {'icon': Icons.info, 'label': 'About Us', 'badge': null},
      {'icon': Icons.logout, 'label': 'Logout', 'badge': null},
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
                  Expanded(
                    child: SingleChildScrollView(
                      child: Column(
                        children: [
                          const SizedBox(height: 24),

                          // User card
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF9F9F9),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: const Color(0xFFE0E0E0)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      // Profile image
                                      Container(
                                        width: 80,
                                        height: 80,
                                        decoration: const BoxDecoration(
                                          color: primaryGreen,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(Icons.person, size: 40, color: Colors.white),
                                      ),

                                      const SizedBox(width: 16),

                                      // User info
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: const [
                                            Text('John Smith', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                                            SizedBox(height: 6),
                                            Text('john.smith@email.com', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                            SizedBox(height: 6),
                                            Text('+1-212-555-0123', style: TextStyle(fontSize: 12, color: Colors.black54)),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 16),

                                  // Edit Profile button
                                  SizedBox(
                                    width: double.infinity,
                                    child: ElevatedButton(
                                      onPressed: () {},
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor: primaryGreen,
                                        padding: const EdgeInsets.symmetric(vertical: 12),
                                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                      ),
                                      child: const Text('Edit Profile', style: TextStyle(fontWeight: FontWeight.w600)),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(height: 24),

                          // Menu list
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            child: ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: menuItems.length,
                              separatorBuilder: (_, __) => const Divider(),
                              itemBuilder: (context, i) {
                                final item = menuItems[i];
                                final isLogout = item['label'] == 'Logout';

                                return GestureDetector(
                                  onTap: () {},
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    child: Row(
                                      children: [
                                        Icon(
                                          item['icon'] as IconData,
                                          size: 24,
                                          color: isLogout ? Colors.red : Colors.black54,
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Text(
                                            item['label'] as String,
                                            style: TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: isLogout ? Colors.red : Colors.black87,
                                            ),
                                          ),
                                        ),
                                        if (item['badge'] != null)
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: primaryGreen,
                                              borderRadius: BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              item['badge'] as String,
                                              style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w600),
                                            ),
                                          ),
                                        Icon(
                                          Icons.chevron_right,
                                          color: Colors.black54,
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 24),
                        ],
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
                        _navItem(Icons.shopping_cart, 'Cart', false),
                        _navItem(Icons.receipt_long, 'Orders', false),
                        _navItem(Icons.person_outline, 'Profile', true),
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

  Widget _navItem(IconData icon, String label, bool active) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? primaryGreen : Colors.black54),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: active ? primaryGreen : Colors.black54, fontSize: 12)),
        ],
      );
}
