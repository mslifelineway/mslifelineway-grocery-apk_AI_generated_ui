// File: presentation/screens/profile/profile_screen.dart

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/models/user_model.dart';
import 'package:grocery_app/app/data/services/auth_service.dart';
import 'package:grocery_app/app/data/services/user_service.dart';
import 'package:grocery_app/app/presentation/widgets/profile_menu_item.dart';
import 'package:iconsax/iconsax.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({Key? key}) : super(key: key);

  final ProfileController controller = Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: Obx(
        () => controller.isLoading.value
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                children: [
                  // Profile header
                  _buildProfileHeader(),

                  // Menu items
                  _buildMenuItems(),
                ],
              ),
      ),
    );
  }

  Widget _buildProfileHeader() {
    return Container(
      padding: const EdgeInsets.all(20),
      color: AppColors.primary.withOpacity(0.1),
      child: Row(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundImage: controller.user.value?.photoUrl != null
                ? NetworkImage(controller.user.value!.photoUrl!)
                : const AssetImage('assets/images/default_avatar.png')
                      as ImageProvider,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  controller.user.value?.name ?? 'Guest',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  controller.user.value?.email ?? 'Not logged in',
                  style: TextStyle(color: Colors.grey[600]),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(Iconsax.star, color: Colors.amber, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      '${controller.user.value?.loyaltyPoints ?? 0} points',
                      style: TextStyle(fontSize: 14, color: Colors.grey[700]),
                    ),
                  ],
                ),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Iconsax.edit1),
            onPressed: () {
              Get.toNamed(AppRoutes.editProfile);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItems() {
    final List<Widget> menuItems = [
      ProfileMenuItem(
        icon: Iconsax.shopping_bag,
        title: 'My Orders',
        subtitle: 'Track, return, or buy again',
        onTap: () {
          Get.toNamed(AppRoutes.orders);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.location,
        title: 'My Addresses',
        subtitle: 'Saved delivery addresses',
        onTap: () {
          Get.toNamed(AppRoutes.addresses);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.card,
        title: 'Payment Methods',
        subtitle: 'Manage your payment options',
        onTap: () {
          Get.toNamed(AppRoutes.paymentMethods);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.heart,
        title: 'My Wishlist',
        subtitle: 'Your saved items',
        onTap: () {
          Get.toNamed(AppRoutes.wishlist);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.notification,
        title: 'Notifications',
        subtitle: 'Manage your notifications',
        onTap: () {
          Get.toNamed(AppRoutes.notifications);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.gift,
        title: 'Loyalty Program',
        subtitle: 'Earn rewards and discounts',
        onTap: () {
          Get.toNamed(AppRoutes.loyalty);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.message_question,
        title: 'Help & Support',
        subtitle: 'FAQs, contact us, privacy policy',
        onTap: () {
          Get.toNamed(AppRoutes.help);
        },
      ),
      ProfileMenuItem(
        icon: Iconsax.setting,
        title: 'Settings',
        subtitle: 'App preferences and permissions',
        onTap: () {
          Get.toNamed(AppRoutes.settings);
        },
      ),
    ];

    return Column(
      children: [
        ...menuItems,
        const Divider(),
        ListTile(
          leading: const Icon(Iconsax.logout, color: Colors.red),
          title: const Text('Sign Out', style: TextStyle(color: Colors.red)),
          onTap: () {
            controller.showSignOutDialog();
          },
        ),
      ],
    );
  }
}

// Controller
class ProfileController extends GetxController {
  final user = Rxn<UserModel>();
  final isLoading = false.obs;

  final UserService _userService = Get.find();
  final AuthService _authService = Get.find();

  @override
  void onInit() {
    super.onInit();
    loadUserData();
  }

  Future<void> loadUserData() async {
    isLoading.value = true;

    try {
      final userData = await _userService.getCurrentUser();
      user.value = userData;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load user data');
    } finally {
      isLoading.value = false;
    }
  }

  void showSignOutDialog() {
    Get.dialog(
      AlertDialog(
        title: const Text('Sign Out'),
        content: const Text('Are you sure you want to sign out?'),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Get.back();
              signOut();
            },
            child: const Text('Sign Out'),
          ),
        ],
      ),
    );
  }

  Future<void> signOut() async {
    isLoading.value = true;

    try {
      await _authService.logout();
      Get.offAllNamed(AppRoutes.login);
      Get.snackbar(
        'Signed Out',
        'You have been signed out successfully',
        snackPosition: SnackPosition.TOP,
      );
    } catch (e) {
      Get.snackbar('Error', 'Failed to sign out');
    } finally {
      isLoading.value = false;
    }
  }
}
