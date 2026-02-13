import 'package:flutter/material.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/widgets/product_card.dart';

class ProductListingScreen extends StatelessWidget {
  const ProductListingScreen({super.key});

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
                  // Header
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () => Navigator.of(context).pop(),
                            child: const Icon(Icons.arrow_back),
                          ),
                          const SizedBox(width: 12),
                          const Text(
                            'Fruits',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.filter_list),
                          ),
                          IconButton(
                            onPressed: () {},
                            icon: const Icon(Icons.sort),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),

                  // Grid of products
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 16,
                        mainAxisSpacing: 16,
                        childAspectRatio: 160 / 240,
                        padding: const EdgeInsets.only(bottom: 16, top: 8),
                        children: List.generate(6, (i) {
                          return ProductCard(
                            onFavorite: () {},
                            onAddToCart: () {},
                            product: ProductModel(
                              id: i.toString(),
                              name: 'Bananas',
                              brand: '',
                              description: '',
                              price: 500.00,
                              discountedPrice: 150,
                              discount: 20,
                              images: [],
                              rating: 3.2,
                              reviewCount: 1,
                              units: [],
                              isFavorite: false,
                              reviews: [],
                              sku: '',
                              categoryId: 'categoryId',
                              stockQuantity: 100,
                            ),
                          );
                        }),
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

  Widget _navItem(IconData icon, String label, bool active) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      Icon(icon, color: active ? primaryGreen : Colors.black54),
      const SizedBox(height: 4),
      Text(
        label,
        style: TextStyle(
          color: active ? primaryGreen : Colors.black54,
          fontSize: 12,
        ),
      ),
    ],
  );
}
