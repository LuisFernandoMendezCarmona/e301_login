import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MenuItem extends StatefulWidget {
  final String text;
  final IconData icon;
  final bool isActive;
  final Function onPressed;

  const MenuItem({super.key, required this.text, required this.icon,  this.isActive = false, required this.onPressed});

  @override
  State<MenuItem> createState() => _MenuItemState();
}

class _MenuItemState extends State<MenuItem> {
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      color: isHover ?
       Colors.white.withAlpha(20): // Efecto sutil al pasar el cursor
       widget.isActive ? 
       Colors.white.withAlpha(40) :
        Colors.transparent,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: widget.isActive ? null : () => widget.onPressed(),
            child: MouseRegion(
              onEnter: (_) => setState(() {
                isHover = true;
              }),
              onExit: (_) => setState(() {
                isHover = false;
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 15),
                child: Row(
                  children: [
                    Icon(
                      widget.icon, 
                      color: (widget.isActive || isHover) 
                          ? const Color(0xFFD97706) 
                          : const Color(0xFFFEF3C7).withAlpha(150),
                      size: 22,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        widget.text, 
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: (widget.isActive || isHover) ? FontWeight.w600 : FontWeight.w400,
                          color: (widget.isActive || isHover) 
                              ? Colors.white 
                              : const Color(0xFFFEF3C7).withAlpha(180),
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ),
          ),
        ),
    );
  }
}