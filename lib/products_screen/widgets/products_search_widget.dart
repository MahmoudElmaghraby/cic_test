import 'package:flutter/material.dart';

class ProductsSearchWidget extends StatelessWidget {
  const ProductsSearchWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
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
    );
  }
}
