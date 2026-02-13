import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/domain/controllers/home_controller.dart';
import 'package:grocery_app/app/presentation/screens/cart/cart_screen.dart';
import 'package:grocery_app/app/presentation/screens/home/dashboard_screen.dart';
import 'package:grocery_app/app/presentation/screens/profile/profile_screen.dart';
import 'package:grocery_app/screens/orders_screen.dart';
import 'package:iconsax/iconsax.dart';

// ✅ CORRECT - DashboardScreen is a child of HomeScreen
// No separate route for DashboardScreen

class HomeScreen extends GetView<HomeController> {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(
        () => IndexedStack(
          index: controller.currentTab.value,
          children: [
            DashboardScreen(), // Child widget, not a route
            OrdersScreen(),
            // SearchScreen(),
            CartScreen(),
            ProfileScreen(),
          ],
        ),
      ),
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: controller.currentTab.value,
          onTap: controller.changeTab,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: AppColors.primary,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Iconsax.omega_circle),
              activeIcon: Icon(Icons.category),
              label: 'Orders',
            ),
            // BottomNavigationBarItem(
            //   icon: Icon(Icons.search_outlined),
            //   activeIcon: Icon(Icons.search),
            //   label: 'Search',
            // ),
            BottomNavigationBarItem(
              icon: Badge(
                label: Text('3'),
                child: Icon(Icons.shopping_cart_outlined),
              ),
              activeIcon: Badge(
                label: Text('3'),
                child: Icon(Icons.shopping_cart),
              ),
              label: 'Cart',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outlined),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
