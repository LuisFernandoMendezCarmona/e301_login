import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MarketingView extends StatefulWidget {
  const MarketingView({super.key});

  @override
  State<MarketingView> createState() => _MarketingViewState();
}

class _MarketingViewState extends State<MarketingView> {
  bool isBroadcasting = false;
  String selectedTemplate = 'Conchas Calientes';

  final Map<String, String> alertTemplates = {
    'Conchas Calientes': '¡Alerta de Conchas! Tanda doradita recién salida del horno en este instante. ¡Ven por las tuyas!',
    'Bolillo Crujiente': '¡Bolillo Calientito! Crujiente y listo para rellenar, recién salido del horno. ¡No te quedes sin el tuyo!',
    'Hojaldres de Tarde': '¿Hora del café? Hojaldres de mantequilla saliendo del horno en 5 minutos. Calidad La Esmeralda.',
    'Pasteles Especiales': '¡Finde dulce! Encarga tu pastel favorito hoy y recibe un descuento sorpresa en tucursal.',
  };

  void _simulateBroadcast(String templateContent) {
    setState(() {
      isBroadcasting = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          isBroadcasting = false;
        });
        showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              backgroundColor: const Color(0xFFFFFBEB),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: Row(
                children: [
                  const Icon(Icons.check_circle, color: Colors.green),
                  const SizedBox(width: 10),
                  Text('¡Alerta Broadcast Enviada!', style: GoogleFonts.playfairDisplay(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                ],
              ),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('La alerta ha sido difundida con éxito:', style: GoogleFonts.outfit(color: const Color(0xFF5D4037))),
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFDF6E2),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(color: const Color(0xFFD7CCC8)),
                    ),
                    child: Text(
                      '"$templateContent"',
                      style: GoogleFonts.outfit(fontSize: 12, fontStyle: FontStyle.italic, color: const Color(0xFF3E2723)),
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    '✓ 1,248 clientes suscritos en la zona recibieron la notificación push.\n✓ Alerta registrada en el panel histórico.',
                    style: GoogleFonts.outfit(fontSize: 12, color: Colors.green[800]),
                  ),
                ],
              ),
              actions: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3E2723)),
                  onPressed: () => Navigator.pop(context),
                  child: Text('Aceptar', style: GoogleFonts.outfit(color: Colors.white)),
                ),
              ],
            );
          },
        );
      }
    });
  }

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
                'Difusión y Alertas de Horno',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Envía alertas push en tiempo real a tus clientes registrados en cuanto saques pan calientito del horno.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Main Section
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Template Selector
                Expanded(
                  flex: 3,
                  child: Card(
                    color: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Selecciona la Alerta de Pan Caliente',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF3E2723),
                            ),
                          ),
                          const SizedBox(height: 15),

                          // Radio list of templates
                          Expanded(
                            child: ListView(
                              children: alertTemplates.keys.map((key) {
                                final isSelected = selectedTemplate == key;
                                return Card(
                                  color: isSelected ? const Color(0xFFFFFBEB) : Colors.grey.shade50,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(10),
                                    side: BorderSide(
                                      color: isSelected ? const Color(0xFFD97706) : Colors.transparent,
                                      width: 1.5,
                                    ),
                                  ),
                                  child: RadioListTile<String>(
                                    title: Text(
                                      key,
                                      style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.bold,
                                        color: const Color(0xFF3E2723),
                                      ),
                                    ),
                                    subtitle: Text(
                                      alertTemplates[key]!,
                                      style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[600]),
                                    ),
                                    value: key,
                                    groupValue: selectedTemplate,
                                    onChanged: (val) {
                                      if (val != null) {
                                        setState(() => selectedTemplate = val);
                                      }
                                    },
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                          const SizedBox(height: 20),

                          // Broadcast Button
                          SizedBox(
                            width: double.infinity,
                            height: 48,
                            child: ElevatedButton.icon(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: isBroadcasting ? Colors.grey : const Color(0xFFEA580C),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                              ),
                              onPressed: isBroadcasting
                                  ? null
                                  : () => _simulateBroadcast(alertTemplates[selectedTemplate]!),
                              icon: isBroadcasting
                                  ? const SizedBox(
                                      width: 20,
                                      height: 20,
                                      child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                                    )
                                  : const Icon(Icons.rocket_launch, color: Colors.white),
                              label: Text(
                                isBroadcasting ? 'Transmitiendo Alerta Caliente...' : '¡Enviar Alerta de Pan Caliente!',
                                style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 20),

                // Subscribes stat card
                Expanded(
                  flex: 2,
                  child: Card(
                    color: const Color(0xFF3E2723),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                    elevation: 2,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.supervised_user_circle, size: 45, color: Color(0xFFFEF3C7)),
                          const SizedBox(height: 15),
                          Text(
                            'Suscriptores Locales',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Clientes de La Esmeralda suscritos para recibir notificaciones de pan calientito en sus celulares.',
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: const Color(0xFFFEF3C7).withAlpha(180),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            '1,248',
                            style: GoogleFonts.playfairDisplay(
                              fontSize: 48,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFFD97706),
                            ),
                          ),
                          Text(
                            'Dispositivos activos en el rango de horneado',
                            style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey[400]),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}