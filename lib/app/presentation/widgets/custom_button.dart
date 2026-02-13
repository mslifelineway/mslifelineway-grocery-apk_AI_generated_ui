// lib/presentation/widgets/custom_button.dart
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/core/values/app_colors.dart';

class CustomButton extends StatelessWidget {
  final VoidCallback? onPressed;
  final String label;
  final IconData? icon;
  final bool isLoading;
  final ButtonVariant variant;
  final double width;
  final double height;

  const CustomButton({
    Key? key,
    required this.onPressed,
    required this.label,
    this.icon,
    this.isLoading = false,
    this.variant = ButtonVariant.primary,
    this.width = double.infinity,
    this.height = 56,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final colors = _getButtonColors();

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: isLoading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colors.backgroundColor,
          foregroundColor: colors.foregroundColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
            side: BorderSide(color: colors.borderColor, width: 1),
          ),
        ),
        child: isLoading
            ? const CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 2,
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (icon != null) ...[
                    Icon(icon, size: 20),
                    const SizedBox(width: 8),
                  ],
                  Text(
                    label,
                    style: Get.textTheme.labelMedium!.copyWith(
                      color: colors.foregroundColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
      ),
    );
  }

  _ButtonColors _getButtonColors() {
    switch (variant) {
      case ButtonVariant.primary:
        return _ButtonColors(
          backgroundColor: AppColors.primary,
          foregroundColor: Colors.white,
          borderColor: AppColors.primary,
        );
      case ButtonVariant.secondary:
        return _ButtonColors(
          backgroundColor: Colors.transparent,
          foregroundColor: AppColors.primary,
          borderColor: AppColors.primary,
        );
      case ButtonVariant.danger:
        return _ButtonColors(
          backgroundColor: Colors.red,
          foregroundColor: Colors.white,
          borderColor: Colors.red,
        );
    }
  }
}

class _ButtonColors {
  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;

  _ButtonColors({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
  });
}

enum ButtonVariant { primary, secondary, danger }
