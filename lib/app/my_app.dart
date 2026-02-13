import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/bindings/app_binding.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/themes/app_themes.dart';
import 'package:grocery_app/app/routes/app_pages.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fresh Basket',
      theme: AppThemes.lightTheme,
      darkTheme: AppThemes.darkTheme,
      themeMode: ThemeMode.light,
      initialRoute: AppRoutes.splash,
      getPages: AppPages.routes,
      initialBinding: AppBinding(),
      debugShowCheckedModeBanner: false,
      locale: DevicePreview.locale(context),
      builder: DevicePreview.appBuilder,
      // Enable GetX logging in development
      enableLog: true,
      // logWriterCallback: Logger.defaultPrinter,
    );
  }
}
