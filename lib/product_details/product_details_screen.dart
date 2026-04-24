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
            _FadeInSlide(
              duration: 600,
              child: ProductDetailsImage(
                imageUrl: productModel.imageUrl,
                productName: productModel.name,
              ),
            ),
            const SizedBox(height: 24),
            _FadeInSlide(
              delay: 200,
              child: ProductInfo(
                name: productModel.name,
                price: productModel.price.toString(),
              ),
            ),
            const SizedBox(height: 24),
            const _FadeInSlide(
              delay: 400,
              child: SizeSelector(),
            ),
            const SizedBox(height: 24),
            const _FadeInSlide(
              delay: 600,
              child: ColorSelector(),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _FadeInSlide extends StatefulWidget {
  final Widget child;
  final int delay;
  final int duration;

  const _FadeInSlide({
    required this.child,
    this.delay = 0,
    this.duration = 800,
  });

  @override
  State<_FadeInSlide> createState() => _FadeInSlideState();
}

class _FadeInSlideState extends State<_FadeInSlide>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;
  late Animation<Offset> _offset;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: widget.duration),
    );

    _opacity = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOut),
    );

    _offset = Tween<Offset>(begin: const Offset(0, 0.2), end: Offset.zero).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutBack),
    );

    if (widget.delay > 0) {
      Future.delayed(Duration(milliseconds: widget.delay), () {
        if (mounted) _controller.forward();
      });
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: SlideTransition(
        position: _offset,
        child: widget.child,
      ),
    );
  }
}
