import 'package:flutter/material.dart';

class ProductDetailsImage extends StatelessWidget {
  final String imageUrl;
  final String productName;

  const ProductDetailsImage({
    super.key,
    required this.imageUrl,
    required this.productName,
  });

  @override
  Widget build(BuildContext context) {

    var screenSize = MediaQuery.of(context).size;
    return Container(
      // 2. بدل 300 الثابتة، هنقوله خد 35% من طول الشاشة
      height: screenSize.height * 0.35,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Hero(
          tag: 'product_$productName',
          child: Image.network(
            imageUrl,
            height: 220,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
