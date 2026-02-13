import 'package:flutter/material.dart';

class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  final PageController _pageController = PageController();
  int _page = 0;
  int _quantity = 1;
  bool _isFavorite = false;

  static const Color primaryGreen = Color(0xFF2ECC71);

  final List<String> _images = [
    'https://via.placeholder.com/375x300.png?text=Avocado+1',
    'https://via.placeholder.com/375x300.png?text=Avocado+2',
    'https://via.placeholder.com/375x300.png?text=Avocado+3',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.only(bottom: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Image gallery (375x300) with top controls
                  SizedBox(
                    width: double.infinity,
                    height: 300,
                    child: Stack(
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: _images.length,
                          onPageChanged: (i) => setState(() => _page = i),
                          itemBuilder: (context, index) => Image.network(
                            _images[index],
                            width: double.infinity,
                            height: 300,
                            fit: BoxFit.cover,
                          ),
                        ),

                        // Top buttons: back, share, favorite
                        Positioned(
                          top: 8,
                          left: 8,
                          right: 8,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _circleButton(icon: Icons.arrow_back, onTap: () => Navigator.of(context).pop()),
                              Row(
                                children: [
                                  _circleButton(icon: Icons.share, onTap: () {}),
                                  const SizedBox(width: 8),
                                  GestureDetector(
                                    onTap: () => setState(() => _isFavorite = !_isFavorite),
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
                                      child: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border, color: _isFavorite ? primaryGreen : Colors.black54),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Dot indicators
                        Positioned(
                          bottom: 8,
                          left: 0,
                          right: 0,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(_images.length, (i) => _dot(i == _page)),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Title
                        const Text(
                          'Hass Avocado',
                          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                        ),

                        const SizedBox(height: 8),

                        // Rating + reviews
                        Row(
                          children: [
                            _starRow(4.5),
                            const SizedBox(width: 8),
                            const Text('4.5', style: TextStyle(fontWeight: FontWeight.w600)),
                            const SizedBox(width: 8),
                            const Text('· 124 reviews', style: TextStyle(color: Colors.black54)),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Price
                        const Text('\$2.99 each', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primaryGreen)),

                        const SizedBox(height: 16),

                        // Quantity selector
                        Row(
                          children: [
                            const Text('Quantity', style: TextStyle(fontWeight: FontWeight.w600)),
                            const Spacer(),
                            Container(
                              decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), border: Border.all(color: const Color(0xFFE0E0E0))),
                              child: Row(
                                children: [
                                  IconButton(onPressed: () => setState(() => _quantity = (_quantity > 1) ? _quantity - 1 : 1), icon: const Icon(Icons.remove)),
                                  Text('$_quantity', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                                  IconButton(onPressed: () => setState(() => _quantity++), icon: const Icon(Icons.add)),
                                ],
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),

                        // Description expandable
                        ExpansionTile(
                          title: const Text('Description', style: TextStyle(fontWeight: FontWeight.w600)),
                          children: const [
                            Padding(
                              padding: EdgeInsets.only(bottom: 12),
                              child: Text('Hass avocados are rich, creamy, and perfect for guacamole or toast. Grown locally and supplied fresh.'),
                            ),
                          ],
                        ),

                        const SizedBox(height: 8),

                        // Nutritional table
                        const Text('Nutritional Information', style: TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 8),
                        Table(
                          columnWidths: const {0: FlexColumnWidth(2), 1: FlexColumnWidth(1)},
                          children: const [
                            TableRow(children: [Text('Serving Size'), Text('100g', textAlign: TextAlign.right)]),
                            TableRow(children: [SizedBox(height: 8), SizedBox(height: 8)]),
                            TableRow(children: [Text('Calories'), Text('160', textAlign: TextAlign.right)]),
                            TableRow(children: [Text('Total Fat'), Text('15g', textAlign: TextAlign.right)]),
                            TableRow(children: [Text('Sodium'), Text('7mg', textAlign: TextAlign.right)]),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),

            // Bottom bar
            Positioned(
              left: 0,
              right: 0,
              bottom: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                color: Colors.white,
                child: Row(
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text('\$2.99', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
                        Text('each', style: TextStyle(color: Colors.black54)),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 220,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: primaryGreen,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        child: const Text('Add to Cart', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dot(bool active) => Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        width: active ? 10 : 8,
        height: active ? 10 : 8,
        decoration: BoxDecoration(color: active ? Colors.white : Colors.white54, shape: BoxShape.circle),
      );

  Widget _circleButton({required IconData icon, required VoidCallback onTap}) => GestureDetector(
        onTap: onTap,
        child: Container(
          width: 40,
          height: 40,
          decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
          child: Icon(icon, color: Colors.black54),
        ),
      );

  Widget _starRow(double rating) {
    final full = rating.floor();
    final half = (rating - full) >= 0.5;
    return Row(
      children: List.generate(5, (i) {
        if (i < full) return const Icon(Icons.star, size: 14, color: Colors.amber);
        if (i == full && half) return const Icon(Icons.star_half, size: 14, color: Colors.amber);
        return const Icon(Icons.star_border, size: 14, color: Colors.amber);
      }),
    );
  }
}
