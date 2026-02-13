import 'package:flutter/material.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';

class SocialLoginButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;
  final Color color;

  const SocialLoginButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.color = AppColors.primary,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 56,
      height: 56,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: IconButton(icon: Icon(icon), color: color, onPressed: onPressed),
    );
  }
}
