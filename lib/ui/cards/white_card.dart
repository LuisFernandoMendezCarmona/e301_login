import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class WhiteCard extends StatelessWidget {
  final String ?title;
  final Widget child;
  final double width;
  const WhiteCard({super.key, this.title, required this.child, this.width = double.infinity});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: EdgeInsets.all(8),
      padding: EdgeInsets.all(10),
      decoration: buildBoxDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (title != null) 
          ...[ //Los 3 puntos indican que se va a expandir el array, es decir, se va a agregar cada uno de los elementos del array al array padre, en este caso, el array de children del Column
            FittedBox(
              fit: BoxFit.contain,
              child: Text(title!, style: GoogleFonts.roboto(fontSize: 15, fontWeight: FontWeight.bold),),
            )

          ]
          
        ],
      ),
    );

  }
  
  BoxDecoration buildBoxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(5),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withAlpha(10),
          blurRadius: 5,
        )
      ]
    );
  }
}