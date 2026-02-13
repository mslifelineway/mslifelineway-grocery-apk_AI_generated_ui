import 'package:flutter/material.dart';

class OrdersScreen extends StatefulWidget {
  const OrdersScreen({super.key});

  static const Color primaryGreen = Color(0xFF2ECC71);

  @override
  State<OrdersScreen> createState() => _OrdersScreenState();
}

class _OrdersScreenState extends State<OrdersScreen> with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  final List<Map<String, dynamic>> _activeOrders = [
    {
      'orderNum': '#12345',
      'date': 'Feb 10, 2025',
      'status': 'Out for Delivery',
      'statusColor': OrdersScreen.primaryGreen,
      'total': '\$15.96',
      'products': ['https://via.placeholder.com/40.png?text=1', 'https://via.placeholder.com/40.png?text=2', 'https://via.placeholder.com/40.png?text=3'],
    },
    {
      'orderNum': '#12344',
      'date': 'Feb 9, 2025',
      'status': 'Confirmed',
      'statusColor': Colors.blue,
      'total': '\$22.50',
      'products': ['https://via.placeholder.com/40.png?text=A', 'https://via.placeholder.com/40.png?text=B', 'https://via.placeholder.com/40.png?text=C'],
    },
  ];

  final List<Map<String, dynamic>> _completedOrders = [
    {
      'orderNum': '#12343',
      'date': 'Feb 8, 2025',
      'status': 'Delivered',
      'statusColor': OrdersScreen.primaryGreen,
      'total': '\$18.75',
      'products': ['https://via.placeholder.com/40.png?text=X', 'https://via.placeholder.com/40.png?text=Y', 'https://via.placeholder.com/40.png?text=Z'],
    },
  ];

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
                          const Text('My Orders', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                  // Tab bar
                  Container(
                    decoration: const BoxDecoration(
                      border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
                    ),
                    child: TabBar(
                      controller: _tabController,
                      labelColor: OrdersScreen.primaryGreen,
                      unselectedLabelColor: Colors.black54,
                      indicatorColor: OrdersScreen.primaryGreen,
                      tabs: [
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text('Active'),
                              SizedBox(width: 6),
                              Badge(label: Text('2'), backgroundColor: OrdersScreen.primaryGreen),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text('Completed'),
                              SizedBox(width: 6),
                              Badge(label: Text('10'), backgroundColor: Colors.grey),
                            ],
                          ),
                        ),
                        Tab(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Text('Cancelled'),
                              SizedBox(width: 6),
                              Badge(label: Text('0'), backgroundColor: Colors.grey),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Tab content
                  Expanded(
                    child: TabBarView(
                      controller: _tabController,
                      children: [
                        // Active tab
                        ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          itemCount: _activeOrders.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, i) => _buildOrderCard(_activeOrders[i]),
                        ),
                        // Completed tab
                        ListView.separated(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          itemCount: _completedOrders.length,
                          separatorBuilder: (_, __) => const SizedBox(height: 12),
                          itemBuilder: (context, i) => _buildOrderCard(_completedOrders[i]),
                        ),
                        // Cancelled tab
                        Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: const [
                              Icon(Icons.cancel_outlined, size: 48, color: Colors.black26),
                              SizedBox(height: 12),
                              Text('No cancelled orders', style: TextStyle(color: Colors.black54)),
                            ],
                          ),
                        ),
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

  Widget _buildOrderCard(Map<String, dynamic> order) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE0E0E0)),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Order header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(order['orderNum'] as String, style: const TextStyle(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(order['date'] as String, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: (order['statusColor'] as Color).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  order['status'] as String,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: order['statusColor'] as Color,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // Product thumbnails
          Row(
            children: [
              for (int i = 0; i < (order['products'] as List).length; i++) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.network(
                    (order['products'] as List)[i] as String,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
                if (i < (order['products'] as List).length - 1) const SizedBox(width: 8),
              ],
            ],
          ),

          const SizedBox(height: 12),

          // Total and button
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Total', style: TextStyle(fontSize: 12, color: Colors.black54)),
                  Text(
                    order['total'] as String,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: OrdersScreen.primaryGreen),
                  ),
                ],
              ),
              const Spacer(),
              SizedBox(
                height: 32,
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: OrdersScreen.primaryGreen,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
                  ),
                  child: const Text('Track Order', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
