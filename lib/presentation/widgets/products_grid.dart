  import 'package:flutter/material.dart';
  import '../../data/models/product.dart';
  import 'product_card.dart';

  class ProductsGrid extends StatelessWidget {
    final List<Product> products;
    final bool isLoading;
    final String? errorMessage;

    const ProductsGrid({
      super.key,
      required this.products,
      this.isLoading = false,
      this.errorMessage,
    });
// edit class SliverGridDelegateWithMaxCrossAxisExtent
    @override
    Widget build(BuildContext context) {
      if (isLoading) {
        return GridView.builder(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: 200, // أقصى عرض للكارت
            childAspectRatio: 0.65, // النسبة بين العرض والارتفاع
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            return ProductCard(product: products[index]);
          },
        );
      }



      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
          maxCrossAxisExtent: 200, // أقصى عرض للكارت
          childAspectRatio: 0.65, // النسبة بين العرض والارتفاع
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
        ),
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ProductCard(product: products[index]);
        },
      );
    }
  }