import 'package:cic_test/products_screen/widgets/page_view/page_view_widget.dart';
import 'package:cic_test/products_screen/widgets/products_app_bar_widget.dart';
import 'package:cic_test/products_screen/widgets/products_search_widget.dart';
import 'package:flutter/material.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    bool isLandscape = MediaQuery.of(context).orientation == Orientation.landscape;
    return SafeArea(
      child: Column(
        children: [
          if (!isLandscape)
          ProductsAppBarWidget(),
          ProductsSearchWidget(),
          Expanded(child: PageViewWidget()),
        ],
      ),
    );
  }
}
