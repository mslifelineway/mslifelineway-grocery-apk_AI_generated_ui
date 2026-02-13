import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/presentation/screens/checkout/checkout_screen.dart';

class OrderStatusBadge extends StatelessWidget {
  final OrderStatus status;

  const OrderStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final (text, color) = _getStatusInfo(status);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: color),
      ),
      child: Text(
        text,
        style: Get.textTheme.bodySmall!.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  (String, Color) _getStatusInfo(OrderStatus status) {
    switch (status) {
      case OrderStatus.pending:
        return ('Pending', Colors.orange);
      case OrderStatus.confirmed:
        return ('Confirmed', Colors.blue);
      case OrderStatus.processing:
        return ('Processing', Colors.purple);
      case OrderStatus.shipped:
        return ('Shipped', Colors.teal);
      case OrderStatus.delivered:
        return ('Delivered', Colors.green);
      case OrderStatus.cancelled:
        return ('Cancelled', Colors.red);
    }
  }
}
