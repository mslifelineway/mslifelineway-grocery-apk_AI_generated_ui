import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:get_storage/get_storage.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'package:grocery_app/app/my_app.dart';

//---------- ENTRY POINT OF FLUTTER APP --------------
void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Keep splash screen until app is ready
  FlutterNativeSplash.preserve(
    widgetsBinding: WidgetsFlutterBinding.ensureInitialized(),
  );

  // Initialize Get Storage for local storage
  await GetStorage.init();

  // Initialize GetStorage
  await GetStorage.init();

  runApp(
    DevicePreview(
      enabled: true, // Set to true for development
      builder: (context) => const MyApp(),
    ),
  );

  // Remove splash screen after initialization
  FlutterNativeSplash.remove();
}
