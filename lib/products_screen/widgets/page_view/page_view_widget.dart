import 'package:cic_test/models/product_model.dart';
import 'package:cic_test/products_screen/widgets/page_view/widgets/product_card.dart';
import 'package:flutter/material.dart';

class PageViewWidget extends StatefulWidget {
  const PageViewWidget({super.key});

  @override
  State<PageViewWidget> createState() => _PageViewWidgetState();
}

class _PageViewWidgetState extends State<PageViewWidget> {
  int currentIndex = 0;

  final List<String> categories = [
    'Explore',
    'Popular',
    'Newest Deals',
    'High ratings',
  ];

  final PageController _pageController = PageController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(categories.length, (index) {
              bool isSelected = currentIndex == index;
              return GestureDetector(
                onTap: () {
                  _pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeInOut,
                  );
                },
                child: Column(
                  children: [
                    Text(
                      categories[index],
                      style: TextStyle(
                        color: isSelected ? Colors.black : Colors.grey,
                        fontSize: isSelected ? 20 : 14,
                      ),
                    ),
                    if (isSelected)
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              );
            }),
          ),
        ),
        Expanded(
          child: PageView(
            onPageChanged: (index) {
              setState(() {
                currentIndex = index;
              });
            },
            controller: _pageController,
            children: [
              GridView.count(
                crossAxisCount: 2,
                padding: const EdgeInsets.all(16),
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: ProductModel.dummyProducts
                    .map((product) => ProductCard(productModel: product))
                    .toList(),
              ),
              const Center(child: Text('popular tap')),
              const Center(child: Text('newest deals ')),
              const Center(child: Text('High ratings')),
            ],
          ),
        ),
      ],
    );
  }
}
