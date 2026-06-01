import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class IconsView extends StatelessWidget {
  const IconsView({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> galleryItems = [
      {
        'title': 'El Amasado Tradicional',
        'subtitle': 'Artesanal y a Mano',
        'desc':
            'Nuestros panaderos amasan diariamente cada pieza con harina de trigo seleccionada, mantequilla pura y levaduras vivas para lograr esponjosidad incomparable.',
        'icon': Icons.flatware_outlined,
        'tag': 'Amasado',
        'color': const Color(0xFF8D6E63),
      },
      {
        'title': 'El Horno de Cúpula',
        'subtitle': 'El Alma de la Casa',
        'desc':
            'El pan se hornea a temperaturas exactas en nuestros hornos especiales, dándole esa costra crujiente de color bronce dorado tan distintiva.',
        'icon': Icons.local_fire_department_outlined,
        'tag': 'Horneado',
        'color': const Color(0xFFEA580C),
      },
      {
        'title': 'Despacho Caliente',
        'subtitle': 'Servicio con Sonrisa',
        'desc':
            'Colocamos el pan calientito directamente de las charolas a las canastas de mimbre. ¡Huele delicioso en toda la cuadra!',
        'icon': Icons.storefront_outlined,
        'tag': 'Venta',
        'color': const Color(0xFFD97706),
      },
      {
        'title': 'Rincón del Café',
        'subtitle': 'El Maridaje Perfecto',
        'desc':
            'Disfruta de tu pan dulce acompañado con café de olla tradicional endulzado con piloncillo y canela de Ceilán.',
        'icon': Icons.coffee_outlined,
        'tag': 'Cafetería',
        'color': const Color(0xFF3E2723),
      },
    ];

    return Container(
      color: const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Galería del Horno',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Nuestros procesos tradicionales e historias horneadas en La Esmeralda.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Gallery Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.45,
              ),
              itemCount: galleryItems.length,
              itemBuilder: (context, index) {
                final item = galleryItems[index];
                final color = item['color'] as Color;

                return Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  elevation: 3,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border(top: BorderSide(color: color, width: 6)),
                      ),
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: color.withAlpha(30),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  item['tag'] as String,
                                  style: GoogleFonts.outfit(
                                    color: color,
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Icon(
                                item['icon'] as IconData,
                                size: 28,
                                color: color,
                              ),
                            ],
                          ),
                          const SizedBox(height: 15),
                          Text(
                            item['title'] as String,
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF3E2723),
                            ),
                          ),
                          Text(
                            item['subtitle'] as String,
                            style: GoogleFonts.outfit(
                              fontSize: 12,
                              color: const Color(0xFFEA580C),
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Expanded(
                            child: Text(
                              item['desc'] as String,
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: Colors.grey[600],
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
