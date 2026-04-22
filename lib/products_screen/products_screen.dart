import 'package:flutter/material.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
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
        AppBar(
          title: Text(
            'Kicker',
            style: TextStyle(fontSize: 24, color: Colors.red),
          ),
          leading: IconButton(icon: Icon(Icons.menu), onPressed: () {}),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0),
              child: CircleAvatar(child: Icon(Icons.person)),
            ),
          ],
          centerTitle: true,
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextFormField(
            decoration: InputDecoration(
              fillColor: Colors.white,
              filled: true,
              suffixIcon: Icon(Icons.search, color: Colors.grey, size: 24),
              hintText: 'e.g Nike Air Jordans',
              hintStyle: TextStyle(
                color: Colors.grey,
                fontWeight: FontWeight.w400,
              ),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(16),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.grey),
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        ),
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
                shrinkWrap: true,
                crossAxisCount: 2,
                padding: const EdgeInsets.all(16),
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
                children: [
                  // --- CARD 1: Nike Air Pegasus ---
                  Column(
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
                          child: Image.network(
                            'https://freepngimg.com/thumb/shoes/28084-5-sneaker-transparent-image.png',
                            height: 110,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Nike Air Pegasus',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$200',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                '99',
                                style: TextStyle(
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
                              SizedBox(
                                width: 45,
                                height: 22,
                                child: Stack(
                                  children: const [
                                    Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/1.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/2.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 20,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/3.jpg',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                '1.2K bought',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star_half, size: 14, color: Colors.amber),
                        ],
                      ),
                    ],
                  ),

                  // --- CARD 2: Jordan Jump XV ---
                  Column(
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
                          child: Image.network(
                            'https://freepngimg.com/thumb/shoes/28090-6-sneaker-file.png',
                            height: 110,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Jordan Jump XV',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$120',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                '99',
                                style: TextStyle(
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
                              SizedBox(
                                width: 45,
                                height: 22,
                                child: Stack(
                                  children: const [
                                    Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/4.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/1.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 20,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/2.jpg',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                '5K bought',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(
                            Icons.star_outline,
                            size: 14,
                            color: Colors.amber,
                          ),
                        ],
                      ),
                    ],
                  ),

                  // --- CARD 3: Nike Raptor ---
                  Column(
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
                          child: Image.network(
                            'https://freepngimg.com/thumb/running_shoes/44-running-shoes-png-image.png',
                            height: 110,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Nike Raptor',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$260',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                '99',
                                style: TextStyle(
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
                              SizedBox(
                                width: 45,
                                height: 22,
                                child: Stack(
                                  children: const [
                                    Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/5.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/6.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 20,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/3.jpg',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                '1.8K bought',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                        ],
                      ),
                    ],
                  ),

                  // --- CARD 4: Basketball Jordans ---
                  Column(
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
                          child: Image.network(
                            'https://freepngimg.com/thumb/running_shoes/48-nike-running-shoes-png-image.png',
                            height: 110,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Basketball Jordans',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$110',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                '99',
                                style: TextStyle(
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
                              SizedBox(
                                width: 45,
                                height: 22,
                                child: Stack(
                                  children: const [
                                    Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/4.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/5.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 20,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/7.jpg',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                '8K bought',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star_half, size: 14, color: Colors.amber),
                        ],
                      ),
                    ],
                  ),

                  Column(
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
                          child: Image.network(
                            'https://freepngimg.com/thumb/running_shoes/48-nike-running-shoes-png-image.png',
                            height: 110,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Basketball Jordans',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '\$110',
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.red,
                                ),
                              ),
                              Text(
                                '99',
                                style: TextStyle(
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
                              SizedBox(
                                width: 45,
                                height: 22,
                                child: Stack(
                                  children: const [
                                    Positioned(
                                      left: 0,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/4.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 10,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/women/5.jpg',
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      left: 20,
                                      child: CircleAvatar(
                                        radius: 11,
                                        backgroundImage: NetworkImage(
                                          'https://randomuser.me/api/portraits/men/7.jpg',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Text(
                                '8K bought',
                                style: TextStyle(
                                  fontSize: 8,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Row(
                        children: const [
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star, size: 14, color: Colors.amber),
                          Icon(Icons.star_half, size: 14, color: Colors.amber),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
              Center(child: Text('popular tap')),
              Center(child: Text('newest deals ')),
              Center(child: Text('High ratings')),
            ],
          ),
        ),
      ],
    );
  }
}
