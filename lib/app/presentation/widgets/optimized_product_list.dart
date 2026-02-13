import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:grocery_app/app/data/models/product_model.dart';
import 'package:grocery_app/widgets/product_card.dart';

class OptimizedProductList extends StatelessWidget {
  final RxList<ProductModel> products;

  const OptimizedProductList({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => ListView.builder(
        itemCount: products.length,
        addAutomaticKeepAlives: true,
        cacheExtent: 500,
        itemBuilder: (context, index) {
          final product = products[index];
          return ProductCard(key: ValueKey(product.id), product: product);
        },
      ),
    );
  }
}
