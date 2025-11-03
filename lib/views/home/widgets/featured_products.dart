import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../controllers/product_controller.dart';
import '../../../controllers/cart_controller.dart';
import '../../../controllers/sales_controller.dart';
import '../../../core/routes/app_routes.dart';
import 'product_card.dart';

class FeaturedProducts extends StatelessWidget {
  const FeaturedProducts({super.key});

  @override
  Widget build(BuildContext context) {
    final productController = Get.find<ProductController>();

    return Obx(() {
      if (productController.featuredProducts.isEmpty) {
        return const SizedBox.shrink();
      }

      return SizedBox(
        height: 280,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: productController.featuredProducts.length,
          itemBuilder: (context, index) {
            final product = productController.featuredProducts[index];
            return SizedBox(
              width: 200,
              child: ProductCard(
                product: product,
                onTap: () => Get.toNamed(
                  AppRoutes.productDetails,
                  arguments: product,
                ),
                onAddToCart: () {
                  final cartController = Get.find<CartController>();
                  final salesController = Get.find<SalesController>();
                  cartController.addToCart(product);
                  salesController.incrementSale(product.id.toString());
                },
              ),
            );
          },
        ),
      );
    });
  }
}

