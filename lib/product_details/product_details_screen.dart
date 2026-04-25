import 'package:cic_test/models/product_model.dart';
import 'package:flutter/material.dart';
import 'widgets/product_details_app_bar.dart';
import 'widgets/product_details_image.dart';
import 'widgets/product_info.dart';
import 'widgets/size_selector.dart';
import 'widgets/color_selector.dart';
import 'widgets/add_to_cart_bottom_bar.dart';

class ProductDetailsScreen extends StatelessWidget {
  final ProductModel productModel;

  const ProductDetailsScreen({
    super.key,
    required this.productModel,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: const ProductDetailsAppBar(),
      bottomNavigationBar: const AddToCartBottomBar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProductDetailsImage(
              imageUrl: productModel.imageUrl,
              productId: productModel.id,
            ),
            const SizedBox(height: 24),
            ProductInfo(
              name: productModel.name,
              price: productModel.price.toString(),
            ),
            const SizedBox(height: 24),
            const SizeSelector(),
            const SizedBox(height: 24),
            const ColorSelector(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
