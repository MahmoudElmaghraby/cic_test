import 'package:flutter/material.dart';

class ProductDetailsImage extends StatelessWidget {
  final String imageUrl;

  const ProductDetailsImage({super.key, required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Center(
        child: Image.network(
          imageUrl,
          height: 220,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
