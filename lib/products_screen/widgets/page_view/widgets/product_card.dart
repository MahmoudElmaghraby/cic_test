import 'package:cic_test/models/product_model.dart';
import 'package:flutter/material.dart';

import '../../../../product_details/product_details_screen.dart';

class ProductCard extends StatelessWidget {
  final ProductModel productModel;

  const ProductCard({super.key, required this.productModel});

  @override
  Widget build(BuildContext context) {
    List<String> priceParts = productModel.price.toString().split('.');
    String priceIntegerPart = priceParts[0];
    String priceDecimalPart = priceParts.length > 1
        ? priceParts[1].padRight(2, '0')
        : '00';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                ProductDetailsScreen(productModel: productModel),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
              const begin = Offset(0.0, 0.05);
              const end = Offset.zero;
              const curve = Curves.easeOut;

              var tween =
                  Tween(begin: begin, end: end).chain(CurveTween(curve: curve));

              return FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position: animation.drive(tween),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 600),
          ),
        );
      },
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 150,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Center(
              child: Hero(
                tag: 'product_${productModel.name}',
                child: Image.network(productModel.imageUrl, height: 110),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            productModel.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '\$$priceIntegerPart',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  Text(
                    priceDecimalPart,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (productModel.buyersImages.isNotEmpty)
                    SizedBox(
                      width: 45,
                      height: 22,
                      child: Stack(
                        children: List.generate(
                          productModel.buyersImages.length > 3
                              ? 3
                              : productModel.buyersImages.length,
                          (index) => Positioned(
                            left: index * 10.0,
                            child: CircleAvatar(
                              radius: 11,
                              backgroundImage: NetworkImage(
                                productModel.buyersImages[index],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  Text(
                    '${productModel.buyersNumber} bought',
                    style: const TextStyle(fontSize: 8, color: Colors.grey),
                  ),
                ],
              ),
            ],
          ),
          Row(
            children: List.generate(5, (index) {
              if (index < productModel.rate.floor()) {
                return const Icon(Icons.star, size: 14, color: Colors.amber);
              } else if (index < productModel.rate &&
                  productModel.rate % 1 != 0) {
                return const Icon(
                  Icons.star_half,
                  size: 14,
                  color: Colors.amber,
                );
              } else {
                return const Icon(
                  Icons.star_outline,
                  size: 14,
                  color: Colors.amber,
                );
              }
            }),
          ),
        ],
      ),
    );
  }
}
