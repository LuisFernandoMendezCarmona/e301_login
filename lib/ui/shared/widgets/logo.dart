import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(top: 30),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.bakery_dining_outlined, 
            color: Color(0xFFD97706), // Ámbar dorado
            size: 28,
          ),
          const SizedBox(width: 10,),
          Text(
            'La Esmeralda', 
            style: GoogleFonts.playfairDisplay(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: const Color(0xFFFEF3C7) // Color crema
            ),
          )
        ],
      ),
    );
  }
}