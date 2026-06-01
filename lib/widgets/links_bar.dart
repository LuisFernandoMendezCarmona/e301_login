import 'package:e301_login/ui/buttons/link_text.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class LinksBar extends StatelessWidget {
  const LinksBar({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Container(
      color: const Color(0xFF1E0E05), // Fondo café oscuro elegante
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 15),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 15,
            runSpacing: 10,
            children: [
              LinkText(texto: 'Nosotros', onPressed: () => print('Nosotros pressed')),
              LinkText(texto: 'Nuestras Sucursales', onPressed: () => print('Sucursales pressed')),
              LinkText(texto: 'Horarios de Horneado', onPressed: () => print('Horarios pressed')),
              LinkText(texto: 'Promociones Especiales', onPressed: () => print('Promos pressed')),
              LinkText(texto: 'Contacto', onPressed: () => print('Contacto pressed')),
              LinkText(texto: 'Bolsa de Trabajo', onPressed: () => print('Trabajo pressed')),
              LinkText(texto: 'Política de Privacidad', onPressed: () => print('Privacidad pressed')),
              LinkText(texto: 'Términos y Condiciones', onPressed: () => print('Terminos pressed')),
            ],
          ),
          const SizedBox(height: 15),
          Text(
            '© ${DateTime.now().year} Panadería La Esmeralda. Tradición y sabor desde 1980.',
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: Colors.grey[500],
              fontSize: 12,
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
}