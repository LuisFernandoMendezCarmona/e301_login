import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LinkText extends StatefulWidget {
  final String texto;
  final Function? onPressed;
  const LinkText({super.key, required this.texto, this.onPressed});

  @override
  State<LinkText> createState() => _LinkTextState();
}

class _LinkTextState extends State<LinkText> {
  bool isOver = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        if(widget.onPressed != null) widget.onPressed!();
      },
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_)=>setState(() => isOver = true),
        onExit: (_)=>setState(() => isOver = false),
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        child: Text(widget.texto, style: GoogleFonts.montserratAlternates(
          fontSize: 14,
          color: Colors.grey[600],
          decoration: TextDecoration.overline
        )),
      ),
      ),
    );
  
  }
}