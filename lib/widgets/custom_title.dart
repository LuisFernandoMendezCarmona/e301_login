import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTitle extends StatelessWidget {
  const CustomTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Icon(
              Icons.bakery_dining_outlined,
              size: 50,
              color: Color(0xFFD97706),
            ),
            const SizedBox(width: 10),
            Text(
              'La Esmeralda',
              style: GoogleFonts.playfairDisplay(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFFFEF3C7),
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        FittedBox(
          fit: BoxFit.contain,
          child: Text(
            'El sabor tradicional\nen tu hogar', 
            style: GoogleFonts.playfairDisplay(
              fontSize: 36, 
              fontWeight: FontWeight.w600, 
              color: Colors.white,
              height: 1.2,
            ),
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Pan caliente recién horneado todos los días',
          style: GoogleFonts.outfit(
            fontSize: 16,
            fontWeight: FontWeight.w300,
            color: Colors.grey[400],
          ),
        ),
      ],
    );
  }
}