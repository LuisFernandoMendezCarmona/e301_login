import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CampeingView extends StatefulWidget {
  const CampeingView({super.key});

  @override
  State<CampeingView> createState() => _CampeingViewState();
}

class _CampeingViewState extends State<CampeingView> {
  final List<Map<String, dynamic>> seasonalCampaigns = [
    {
      'title': 'Campaña Pan de Muerto',
      'date': 'Octubre - Noviembre',
      'desc': 'Tradicional pan aromatizado con esencia de azahar y ralladura de naranja, espolvoreado con azúcar o ajonjolí.',
      'icon': Icons.brightness_low_outlined,
      'isAnnounced': true,
      'specialty': 'Pan de Muerto Relleno de Nata',
    },
    {
      'title': 'Campaña Rosca de Reyes',
      'date': 'Diciembre - Enero',
      'desc': 'Deliciosa rosca horneada con frutas secas cristalizadas, acitrón y la clásica pasta de azúcar que a todos les encanta.',
      'icon': Icons.brightness_high_outlined,
      'isAnnounced': false,
      'specialty': 'Rosca de Reyes rellena de Crema de Avellanas',
    },
    {
      'title': 'Empanadas de Cuaresma',
      'date': 'Febrero - Marzo',
      'desc': 'Especialidades saladas y dulces horneadas durante la cuaresma con rellenos tradicionales de atún, piña, crema pastelera o manzana.',
      'icon': Icons.eco_outlined,
      'isAnnounced': false,
      'specialty': 'Empanada de Atún Especial del Chef',
    },
  ];

  @override
  Widget build(BuildContext context) {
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
                'Campañas de Pan de Temporada',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Planifica y anuncia las especialidades anuales de la panadería. Activa el anuncio para mostrarlo en el catálogo público.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Campaigns list grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 18,
                mainAxisSpacing: 18,
                childAspectRatio: 0.95,
              ),
              itemCount: seasonalCampaigns.length,
              itemBuilder: (context, index) {
                final camp = seasonalCampaigns[index];
                final isAnn = camp['isAnnounced'] as bool;
                
                return Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              backgroundColor: const Color(0xFFFFFBEB),
                              child: Icon(camp['icon'] as IconData, color: const Color(0xFFD97706)),
                            ),
                            Switch(
                              activeColor: const Color(0xFFD97706),
                              value: isAnn,
                              onChanged: (val) {
                                setState(() {
                                  seasonalCampaigns[index]['isAnnounced'] = val;
                                });
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      val 
                                          ? '¡${camp['title']} anunciada en la tienda pública!' 
                                          : 'Anuncio de ${camp['title']} retirado.',
                                    ),
                                    backgroundColor: val ? const Color(0xFFD97706) : const Color(0xFF3E2723),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          camp['title'] as String,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3E2723),
                          ),
                        ),
                        Text(
                          camp['date'] as String,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFFEA580C),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Expanded(
                          child: Text(
                            camp['desc'] as String,
                            style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ),
                        const Divider(),
                        Text(
                          'Especialidad de la Casa:',
                          style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF8D6E63)),
                        ),
                        Text(
                          camp['specialty'] as String,
                          style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723)),
                        ),
                      ],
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