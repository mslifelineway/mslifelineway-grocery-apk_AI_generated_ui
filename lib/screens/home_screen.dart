import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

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
                  // Content
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Top row: location + bell
                          Row(
                            children: [
                              Expanded(
                                child: Row(
                                  children: const [
                                    Icon(Icons.place, color: Colors.black54),
                                    SizedBox(width: 8),
                                    Text('New York', style: TextStyle(fontWeight: FontWeight.w600)),
                                    SizedBox(width: 6),
                                    Icon(Icons.arrow_drop_down, size: 20, color: Colors.black54),
                                  ],
                                ),
                              ),
                              IconButton(
                                onPressed: () {},
                                icon: const Icon(Icons.notifications_none),
                              ),
                            ],
                          ),

                          const SizedBox(height: 16),

                          // Search bar (width 335)
                          Center(
                            child: SizedBox(
                              width: 335,
                              child: TextField(
                                decoration: InputDecoration(
                                  hintText: 'Search for products',
                                  prefixIcon: const Icon(Icons.search),
                                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                                ),
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Categories horizontal
                          SizedBox(
                            height: 100,
                            child: ListView.separated(
                              scrollDirection: Axis.horizontal,
                              itemCount: _categories.length,
                              separatorBuilder: (_, __) => const SizedBox(width: 12),
                              itemBuilder: (context, index) {
                                final cat = _categories[index];
                                return SizedBox(
                                  width: 80,
                                  height: 100,
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 56,
                                        height: 56,
                                        decoration: BoxDecoration(
                                          color: primaryGreen.withOpacity(0.08),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Icon(cat['icon'] as IconData, color: primaryGreen),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        cat['label'] as String,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(fontSize: 12),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Promotional banner carousel
                          Center(
                            child: SizedBox(
                              width: 335,
                              height: 140,
                              child: PageView.builder(
                                itemCount: 3,
                                controller: PageController(viewportFraction: 0.95),
                                itemBuilder: (context, index) {
                                  return Container(
                                    margin: const EdgeInsets.symmetric(horizontal: 6),
                                    decoration: BoxDecoration(
                                      color: Colors.orangeAccent.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Center(
                                      child: Text(
                                        'Weekly Specials 20% OFF',
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.95),
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),

                          const SizedBox(height: 16),

                          // Products grid (2 columns, 4 products)
                          GridView.count(
                            crossAxisCount: 2,
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 160 / 240,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            children: List.generate(4, (i) => _buildProductCard(context, i)),
                          ),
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
                        _navItem(Icons.home, 'Home', true),
                        _navItem(Icons.shopping_cart, 'Cart', false),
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

  static const List<Map<String, Object>> _categories = [
    {'label': 'All', 'icon': Icons.grid_view},
    {'label': 'Fruits', 'icon': Icons.apple},
    {'label': 'Vegetables', 'icon': Icons.grass},
    {'label': 'Dairy', 'icon': Icons.icecream},
    {'label': 'Meat', 'icon': Icons.set_meal},
    {'label': 'Snacks', 'icon': Icons.fastfood},
  ];

  Widget _navItem(IconData icon, String label, bool active) => Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: active ? primaryGreen : Colors.black54),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: active ? primaryGreen : Colors.black54, fontSize: 12)),
        ],
      );

  Widget _buildProductCard(BuildContext context, int index) {
    final product = {
      'name': 'Product ${index + 1}',
      'price': '\$${(index + 1) * 3}.99',
      'image': 'https://via.placeholder.com/160x120.png?text=Prod${index + 1}'
    };

    return SizedBox(
      width: 160,
      height: 240,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFF0F0F0)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  child: Image.network(
                    product['image'] as String,
                    width: double.infinity,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                    child: const Icon(Icons.favorite_border, size: 18),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(product['name'] as String, style: const TextStyle(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Text(product['price'] as String, style: const TextStyle(color: Colors.black87)),
                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: primaryGreen,
                        padding: const EdgeInsets.symmetric(vertical: 8),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      child: const Text('Add to Cart', style: TextStyle(fontSize: 14)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
