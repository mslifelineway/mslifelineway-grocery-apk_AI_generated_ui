import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get/get.dart';
import 'package:grocery_app/example/example1.dart';
import 'package:grocery_app/example/example2.dart';
import 'package:grocery_app/screens/cart_screen.dart';
import 'package:grocery_app/screens/checkout_address_screen.dart';
import 'package:grocery_app/screens/checkout_payment_screen.dart';
import 'package:grocery_app/screens/home_screen.dart';
import 'package:grocery_app/screens/live_tracking_screen.dart';
import 'package:grocery_app/screens/onboarding_screen.dart';
import 'package:grocery_app/screens/onboarding_screen2.dart';
import 'package:grocery_app/screens/onboarding_screen3.dart';
import 'package:grocery_app/screens/login_screen.dart';
import 'package:grocery_app/screens/order_review_screen.dart';
import 'package:grocery_app/screens/orders_screen.dart';
import 'package:grocery_app/screens/password_reset_screen.dart';
import 'package:grocery_app/screens/product_listing_screen.dart';
import 'package:grocery_app/screens/profile_screen.dart';
import 'package:grocery_app/screens/signup_screen.dart';
import 'package:grocery_app/utils/theme/theme.dart';

//-- USE THIS CLASS TO SETUP THEMES, INITIAL BINDINGS, ANY ANIMATIONS, AND MUCH MORE ------
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    debugPrint('_____ APPLYING THEME: ${ThemeMode.dark}');

    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      themeMode: ThemeMode.system,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      home: const OrdersScreen(),
    );
  }
}
