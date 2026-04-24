import 'package:flutter/material.dart';

class SimpleAnimationScreen extends StatefulWidget {
  const SimpleAnimationScreen({super.key});

  @override
  State<SimpleAnimationScreen> createState() => _SimpleAnimationScreenState();
}

class _SimpleAnimationScreenState extends State<SimpleAnimationScreen> {
  // متغير بيحدد حالة الشكل (مقفول ولا مفتوح)
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Implicit Animation')),
      body: Center(
        child: GestureDetector(
          onTap: () {
            // لما ندوس، بنعكس الحالة، وفلاتر هيتكفل بالباقي!
            setState(() {
              isExpanded = !isExpanded;
            });
          },
          // السحر كله هنا: AnimatedContainer
          child: AnimatedContainer(
            // 1. لازم نحدد المدة
            duration: const Duration(milliseconds: 500),
            // 2. بنحدد شكل الحركة (جرب تغيرها لـ Curves.bounceOut)
            curve: Curves.easeInOut,

            // الخصائص دي بتتغير بناءً على حالة المتغير
            width: isExpanded ? 200 : 100,
            height: isExpanded ? 60 : 100,
            decoration: BoxDecoration(
              color: isExpanded ? Colors.green : Colors.red,
              borderRadius: BorderRadius.circular(isExpanded ? 30 : 10),
            ),
            child: Center(
              child: Text(
                isExpanded ? 'Added to Cart ✓' : 'Add',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ),
      ),
    );
  }
}