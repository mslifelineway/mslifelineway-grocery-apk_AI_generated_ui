import 'package:flutter/material.dart';
import 'package:grocery_app/app/presentation/widgets/custom_text_field.dart';

class ForgotPasswordScreen extends StatelessWidget {
  final _emailController = TextEditingController();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forgot Password')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 40),
            Text(
              'Reset Password',
              style: Theme.of(
                context,
              ).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Text(
              'Enter your email address and we\'ll send you a link to reset your password',
              style: TextStyle(color: Colors.grey[600]),
            ),

            const SizedBox(height: 40),

            CustomTextField(
              controller: _emailController,
              label: 'Email Address',
              hint: 'Enter your email',
              prefixIcon: Icons.email_outlined,
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: _sendResetLink,
              child: const Text('Send Reset Link'),
            ),

            const SizedBox(height: 20),

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Back to Sign In'),
            ),
          ],
        ),
      ),
    );
  }

  void _sendResetLink() async {
    // Implement password reset logic
  }
}
