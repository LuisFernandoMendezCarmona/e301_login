import 'package:flutter/material.dart';

class CustomInputs {
  static InputDecoration loginInputDecoration({
    required String hint,
    required String label,
    IconData? icon,
    String? imagePath,
  }){
    Widget? prefixWidget;
    if (imagePath != null) {
      prefixWidget = Padding(
        padding: const EdgeInsets.all(8.0),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Image.asset(
            imagePath,
            width: 28,
            height: 28,
            fit: BoxFit.cover,
            errorBuilder: (context, error, stackTrace) =>
                Icon(icon ?? Icons.image_outlined, color: const Color(0xFFD97706)),
          ),
        ),
      );
    } else if (icon != null) {
      prefixWidget = Icon(icon, color: const Color(0xFFD97706));
    }

    return InputDecoration(
      border: const OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFF8D6E63)), // Café claro
      ),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: const Color(0xFFFEF3C7).withAlpha(80)), // Crema suave translúcida
      ),
      focusedBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Color(0xFFD97706), width: 2), // Ámbar dorado enfocado
      ),
      errorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.redAccent),
      ),
      focusedErrorBorder: const OutlineInputBorder(
        borderSide: BorderSide(color: Colors.redAccent, width: 2),
      ),
      hintText: hint,
      labelText: label,
      prefixIcon: prefixWidget,
      labelStyle: const TextStyle(color: Color(0xFFBCAAA4)), // Crema apagado
      hintStyle: const TextStyle(color: Color(0xFF795548)), // Café suave
    );
  }

  static InputDecoration searchInputDecoration({
    required String hint,
    required IconData icon,
  }){
    return InputDecoration(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: const BorderSide(color: Color(0xFFD97706), width: 1.5),
      ),
      fillColor: const Color(0xFFFFFBEB),
      filled: true,
      hintText: hint,
      prefixIcon: Icon(icon, color: const Color(0xFF795548)), 
      labelStyle: const TextStyle(color: Color(0xFF795548)),
      hintStyle: const TextStyle(color: Color(0xFF8D6E63)),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
    );
  }
}