// lib/presentation/widgets/custom_badge.dart
import 'package:flutter/material.dart';

class CustomBadge extends StatelessWidget {
  final Widget child;
  final String? count;
  final bool showBadge;
  final Color badgeColor;
  final Color textColor;

  const CustomBadge({
    super.key,
    required this.child,
    this.count,
    this.showBadge = false,
    this.badgeColor = Colors.red,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    if (!showBadge) return child;

    return Stack(
      clipBehavior: Clip.none,
      children: [
        child,
        Positioned(
          top: -8,
          right: -8,
          child: Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: badgeColor,
              shape: BoxShape.circle,
            ),
            constraints: const BoxConstraints(minWidth: 16, minHeight: 16),
            child: Center(
              child: Text(
                count ?? '',
                style: TextStyle(
                  color: textColor,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
