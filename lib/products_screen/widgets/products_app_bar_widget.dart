import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ProductsAppBarWidget extends StatelessWidget {
  const ProductsAppBarWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Text(
        'Kicker',
        style: GoogleFonts.pacifico(
          textStyle: const TextStyle(
            fontSize: 28,
            color: Color(0xFFE53935),
            letterSpacing: 1.2,
          ),
        ),
      ),
      leading: IconButton(icon: Icon(Icons.menu), onPressed: () {}),
      actions: [
        Padding(
          padding: const EdgeInsets.only(right: 16.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://randomuser.me/api/portraits/men/2.jpg',
            ),
          ),
        ),
      ],
      centerTitle: true,
    );
  }
}
