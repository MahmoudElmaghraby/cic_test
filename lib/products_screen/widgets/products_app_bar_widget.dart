import 'package:flutter/material.dart';

class ProductsAppBarWidget extends StatelessWidget {
  const ProductsAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return  AppBar(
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
    );
  }
}
