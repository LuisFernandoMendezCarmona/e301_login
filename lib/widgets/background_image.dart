import 'package:flutter/material.dart';

class BackgroundImage extends StatelessWidget {
  const BackgroundImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: buildBoxDecoration(),
      child: Container(
        color: const Color(0xFF3E2723).withAlpha(120), // Filtro de color chocolate cálido
      ),
    );
  }
  
  BoxDecoration buildBoxDecoration() {
    return const BoxDecoration(
      image: DecorationImage(
        image: AssetImage('assets/pan-mexicano-1.jpg'),
        fit: BoxFit.cover,
      ),
    );
  }
}