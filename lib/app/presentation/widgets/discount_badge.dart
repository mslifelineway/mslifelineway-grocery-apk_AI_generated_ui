import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DiscountBadge extends StatelessWidget {
  final int discount;
  final double size;
  final Color backgroundColor;
  final Color textColor;
  final bool showPercentSign;

  const DiscountBadge({
    super.key,
    required this.discount,
    this.size = 40,
    this.backgroundColor = Colors.red,
    this.textColor = Colors.white,
    this.showPercentSign = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size * 0.6,
      padding: EdgeInsets.symmetric(
        horizontal: size * 0.15,
        vertical: size * 0.1,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(size * 0.2),
          bottomRight: Radius.circular(size * 0.2),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '$discount',
              style: Get.textTheme.bodySmall!.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.25,
              ),
            ),
            if (showPercentSign)
              Text(
                '%',
                style: Get.textTheme.bodySmall!.copyWith(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: size * 0.2,
                ),
              ),
            const SizedBox(width: 2),
            Text(
              'OFF',
              style: Get.textTheme.bodySmall!.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.18,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Alternative: Circular Discount Badge
class CircularDiscountBadge extends StatelessWidget {
  final int discount;
  final double size;
  final Color backgroundColor;
  final Color textColor;

  const CircularDiscountBadge({
    Key? key,
    required this.discount,
    this.size = 50,
    this.backgroundColor = Colors.red,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$discount%',
              style: Get.textTheme.headlineSmall!.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.3,
              ),
            ),
            Text(
              'OFF',
              style: Get.textTheme.bodySmall!.copyWith(
                color: textColor,
                fontWeight: FontWeight.bold,
                fontSize: size * 0.16,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Alternative: Ribbon Style Discount Badge
class RibbonDiscountBadge extends StatelessWidget {
  final int discount;
  final Color color;
  final Color textColor;

  const RibbonDiscountBadge({
    Key? key,
    required this.discount,
    this.color = Colors.red,
    this.textColor = Colors.white,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: color,
        borderRadius: const BorderRadius.only(
          topRight: Radius.circular(8),
          bottomRight: Radius.circular(8),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 4,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Text(
        '$discount% OFF',
        style: Get.textTheme.bodySmall!.copyWith(
          color: textColor,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
