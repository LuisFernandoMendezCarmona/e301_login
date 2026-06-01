import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class BlackView extends StatefulWidget {
  const BlackView({super.key});

  @override
  State<BlackView> createState() => _BlackViewState();
}

class _BlackViewState extends State<BlackView> {
  final nameController = TextEditingController(text: 'Panadería La Esmeralda');
  final hoursController = TextEditingController(text: 'Lunes a Domingo, 6:00 AM - 9:00 PM');
  final addressController = TextEditingController(text: 'Av. Principal #450, Col. Centro');

  @override
  void dispose() {
    nameController.dispose();
    hoursController.dispose();
    addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);
    final isDark = service.activeTheme == 'horno';

    return Container(
      color: isDark ? const Color(0xFF1E0E05) : const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          // Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Ajustes del Horno y Aplicación',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: isDark ? const Color(0xFFFEF3C7) : const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Personaliza los parámetros operativos de la panadería y el tema de color visual.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Aesthetics Settings
              Expanded(
                child: Card(
                  color: isDark ? const Color(0xFF2A1508) : Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Apariencia del Tablero',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? const Color(0xFFFEF3C7) : const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 15),
                        
                        // Theme Selector Options
                        ListTile(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          tileColor: !isDark ? const Color(0xFFFFFBEB) : Colors.transparent,
                          leading: const Icon(Icons.wb_sunny_outlined, color: Color(0xFFD97706)),
                          title: Text(
                            'Amanecer de Trigo (Modo Claro)',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white70 : const Color(0xFF3E2723),
                            ),
                          ),
                          subtitle: Text('Esquema rústico suave crema ideal para el día', style: GoogleFonts.outfit(fontSize: 11)),
                          trailing: !isDark ? const Icon(Icons.check_circle, color: Color(0xFFD97706)) : null,
                          onTap: () {
                            if (isDark) service.toggleTheme();
                          },
                        ),
                        const SizedBox(height: 10),
                        ListTile(
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                          tileColor: isDark ? const Color(0xFF1E0E05) : Colors.transparent,
                          leading: const Icon(Icons.nightlight_round_outlined, color: Color(0xFFEA580C)),
                          title: Text(
                            'Horno Nocturno (Modo Oscuro)',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              color: isDark ? Colors.white : const Color(0xFF3E2723),
                            ),
                          ),
                          subtitle: Text('Tema acogedor color cocoa de baja luminosidad', style: GoogleFonts.outfit(fontSize: 11)),
                          trailing: isDark ? const Icon(Icons.check_circle, color: Color(0xFFEA580C)) : null,
                          onTap: () {
                            if (!isDark) service.toggleTheme();
                          },
                        ),
                        const SizedBox(height: 25),
                        
                        // Temperature Stats
                        Text(
                          'Estado Técnico del Horno',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: isDark ? const Color(0xFFFEF3C7) : const Color(0xFF8D6E63),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Icon(Icons.local_fire_department, color: isDark ? const Color(0xFFEA580C) : const Color(0xFF3E2723)),
                            const SizedBox(width: 8),
                            Text('Temperatura Horno 1: ', style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black)),
                            Text('185 °C (Óptima)', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.green)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Icon(Icons.local_fire_department_outlined, color: isDark ? const Color(0xFFD97706) : const Color(0xFF3E2723)),
                            const SizedBox(width: 8),
                            Text('Temperatura Horno 2: ', style: GoogleFonts.outfit(color: isDark ? Colors.white70 : Colors.black)),
                            Text('160 °C (Precalentando)', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: Colors.orange)),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // 2. Bakery Operations Form
              Expanded(
                child: Card(
                  color: isDark ? const Color(0xFF2A1508) : Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Datos de la Sucursal',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: isDark ? const Color(0xFFFEF3C7) : const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: nameController,
                          style: TextStyle(color: isDark ? Colors.white : const Color(0xFF3E2723)),
                          decoration: InputDecoration(
                            labelText: 'Nombre Comercial',
                            labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: isDark ? const Color(0xFFEA580C) : const Color(0xFFD97706))),
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: hoursController,
                          style: TextStyle(color: isDark ? Colors.white : const Color(0xFF3E2723)),
                          decoration: InputDecoration(
                            labelText: 'Horario de Atención',
                            labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: isDark ? const Color(0xFFEA580C) : const Color(0xFFD97706))),
                          ),
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: addressController,
                          style: TextStyle(color: isDark ? Colors.white : const Color(0xFF3E2723)),
                          decoration: InputDecoration(
                            labelText: 'Dirección Física',
                            labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: isDark ? const Color(0xFFEA580C) : const Color(0xFFD97706))),
                          ),
                        ),
                        const SizedBox(height: 25),
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isDark ? const Color(0xFFEA580C) : const Color(0xFF3E2723),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: const Text('¡Datos de la panadería guardados con éxito!'),
                                  backgroundColor: isDark ? const Color(0xFFEA580C) : const Color(0xFF3E2723),
                                ),
                              );
                            },
                            child: Text(
                              'Guardar Datos',
                              style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}