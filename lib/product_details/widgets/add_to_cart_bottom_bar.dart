import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AddToCartBottomBar extends StatelessWidget {
  const AddToCartBottomBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Add to Cart',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(width: 16),
          SvgPicture.asset(
            'assets/cart_icon.svg',
            colorFilter: const ColorFilter.mode(Colors.black87, BlendMode.srcIn),
          ),
        ],
      ),
    );
  }
}
