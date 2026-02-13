import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/routes/app_router.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';
import 'package:grocery_app/app/data/services/auth_service.dart';
import 'package:grocery_app/app/data/services/storage_service.dart';
import 'package:grocery_app/core/utils/validators.dart';
import 'package:grocery_app/app/presentation/widgets/custom_button.dart';
import 'package:grocery_app/app/presentation/widgets/custom_text_field.dart';
import 'package:grocery_app/app/presentation/widgets/social_login_button.dart';
import 'package:iconsax/iconsax.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});

  final LoginController controller = Get.put(LoginController());
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 40),

                // Header
                Text(
                  'Welcome Back!',
                  style: Get.textTheme.headlineLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Sign in to continue shopping',
                  style: Get.textTheme.headlineLarge!.copyWith(
                    color: AppColors.grey,
                  ),
                ),

                const SizedBox(height: 40),

                // Email field
                CustomTextField(
                  controller: controller.emailController,
                  label: 'Email Address',
                  hint: 'Enter your email',
                  prefixIcon: Iconsax.sms,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) => Validators.email(value),
                ),

                const SizedBox(height: 20),

                // Password field
                Obx(
                  () => CustomTextField(
                    controller: controller.passwordController,
                    label: 'Password',
                    hint: 'Enter your password',
                    prefixIcon: Iconsax.lock,
                    obscureText: !controller.showPassword.value,
                    suffixIcon: controller.showPassword.value
                        ? Iconsax.eye
                        : Iconsax.eye_slash,

                    onSuffixTap: controller.togglePasswordVisibility,
                    validator: (value) => Validators.password(value),
                  ),
                ),

                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Get.toNamed(AppRoutes.forgotPassword),
                    child: const Text('Forgot Password?'),
                  ),
                ),

                const SizedBox(height: 30),

                // Sign in button
                Obx(
                  () => CustomButton(
                    onPressed: controller.isLoading.value
                        ? null
                        : () => controller.login(formKey),
                    isLoading: controller.isLoading.value,
                    label: 'Sign In',
                  ),
                ),

                const SizedBox(height: 20),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        'or continue with',
                        style: Get.textTheme.bodySmall!.copyWith(
                          color: AppColors.grey,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),

                const SizedBox(height: 20),

                // Social login buttons
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SocialLoginButton(
                      icon: Iconsax.gallery,
                      onPressed: controller.signInWithGoogle,
                    ),
                    const SizedBox(width: 20),
                    SocialLoginButton(
                      icon: Iconsax.activity,
                      onPressed: controller.signInWithFacebook,
                    ),
                    const SizedBox(width: 20),
                    SocialLoginButton(
                      icon: Iconsax.activity1,
                      onPressed: controller.signInWithApple,
                    ),
                  ],
                ),

                const SizedBox(height: 40),

                // Sign up link
                Center(
                  child: GestureDetector(
                    onTap: () => Get.toNamed(AppRoutes.register),
                    child: RichText(
                      text: TextSpan(
                        text: "Don't have an account? ",
                        style: Get.textTheme.bodyMedium!.copyWith(
                          color: AppColors.grey,
                        ),
                        children: [
                          TextSpan(
                            text: 'Sign Up',
                            style: Get.textTheme.bodyMedium!.copyWith(
                              color: AppColors.primary,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Controller
class LoginController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final showPassword = false.obs;
  final isLoading = false.obs;
  final errorMessage = ''.obs;

  final AuthService _authService = Get.find();
  final StorageService _storage = Get.find();

  void togglePasswordVisibility() {
    showPassword.value = !showPassword.value;
  }

  Future<void> login(GlobalKey<FormState> formKey) async {
    // if (!formKey.currentState!.validate()) return;

    isLoading.value = true;
    errorMessage.value = '';

    try {
      // final response = await _authService.login(
      //   email: emailController.text.trim(),
      //   password: passwordController.text,
      // );

      final Map<String, dynamic> response = {
        "success": true,
        "token": "text_auth_token",
        "message": "Logged in success",
        "user": {
          "id": "test_123",
          "name": "Mukesh Kumar",
          "email": "mukesh.kumar@gmail.com",
        },
      };

      if (response['success']) {
        // Save token
        await _storage.write('token', response['token']);
        // await _storage.write('user', response.user?.toJson());
        await _storage.write('user', response['user']);

        Get.offAllNamed(AppRoutes.home);
        Get.snackbar(
          'Welcome!',
          'Logged in successfully',
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );
      } else {
        errorMessage.value = response['message'];
        Get.snackbar(
          'Error',
          response['message'],
          snackPosition: SnackPosition.TOP,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      debugPrint('Error in login: ${e} ');
      errorMessage.value = 'An error occurred. Please try again.';
      Get.snackbar(
        'Error',
        'An error occurred. Please try again.',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> signInWithGoogle() async {
    // Implement Google sign-in
  }

  Future<void> signInWithFacebook() async {
    // Implement Facebook sign-in
  }

  Future<void> signInWithApple() async {
    // Implement Apple sign-in
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }
}
