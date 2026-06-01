import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DiscountsView extends StatefulWidget {
  const DiscountsView({super.key});

  @override
  State<DiscountsView> createState() => _DiscountsViewState();
}

class _DiscountsViewState extends State<DiscountsView> {
  final _formKey = GlobalKey<FormState>();
  final codeController = TextEditingController();
  final percentController = TextEditingController();

  @override
  void dispose() {
    codeController.dispose();
    percentController.dispose();
    super.dispose();
  }

  void _showAddCouponDialog(BuildContext context, BakeryService service) {
    codeController.clear();
    percentController.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFBEB),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(
            'Crear Cupón de Panadería',
            style: GoogleFonts.playfairDisplay(
              color: const Color(0xFF3E2723),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: codeController,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) return 'Ingresa el código';
                    final cleaned = value.trim().toUpperCase();
                    if (service.coupons.any((c) => c.code == cleaned)) return 'El código ya existe';
                    return null;
                  },
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: const InputDecoration(
                    labelText: 'Código de Cupón (ej: ESMERALDA20)',
                    labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: percentController,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    if (value == null || value.isEmpty) return 'Ingresa porcentaje';
                    final num = double.tryParse(value);
                    if (num == null || num <= 0 || num > 100) return 'Ingresa un porcentaje de 1 a 100';
                    return null;
                  },
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: const InputDecoration(
                    labelText: 'Porcentaje de Descuento (%)',
                    labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                    focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar', style: GoogleFonts.outfit(color: const Color(0xFF8D6E63))),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3E2723),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final code = codeController.text.trim();
                  final pct = double.parse(percentController.text);
                  service.addCoupon(code, pct);
                  
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('¡Cupón $code creado con éxito!'),
                      backgroundColor: const Color(0xFFD97706),
                    ),
                  );
                }
              },
              child: Text('Crear Cupón', style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);

    // Bakery fixed marketing promotions
    final List<Map<String, String>> promoBanners = [
      {
        'title': 'Miércoles de Bolillo 5x4',
        'desc': 'Compra 4 piezas de bolillo calientito y te regalamos la 5ta pieza gratis. Promoción válida todo el día.',
        'tag': 'Ahorro Diario',
      },
      {
        'title': 'Día del Pan Dulce - 10%',
        'desc': 'Todos los martes obtén 10% de descuento en la compra de 6 o más piezas de pan dulce tradicional.',
        'tag': 'Favorito',
      },
      {
        'title': 'Pastel Familiar Especial',
        'desc': 'Encarga tu pastel familiar con 3 días de anticipación y llévate gratis una vela de bengala gigante.',
        'tag': 'Celebración',
      },
    ];

    return Container(
      color: const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Promociones y Cupones',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3E2723),
                    ),
                  ),
                  Text(
                    'Administra las ofertas vigentes y cupones de descuento para el carrito de La Esmeralda.',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      color: const Color(0xFF8D6E63),
                    ),
                  ),
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFD97706),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                ),
                onPressed: () => _showAddCouponDialog(context, service),
                icon: const Icon(Icons.add, color: Colors.white),
                label: Text(
                  'Crear Cupón',
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Promotions Title
          Text(
            'Ofertas Fijas en Sucursales',
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF3E2723),
            ),
          ),
          const SizedBox(height: 15),

          // Promos list row
          Row(
            children: promoBanners.map((promo) {
              return Expanded(
                child: Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            promo['tag']!,
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFD97706),
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          promo['title']!,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          promo['desc']!,
                          style: GoogleFonts.outfit(
                            fontSize: 12,
                            color: Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 35),

          // Coupons section
          Text(
            'Códigos de Descuento Activos (Carrito)',
            style: GoogleFonts.playfairDisplay(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF3E2723),
            ),
          ),
          const SizedBox(height: 15),

          // Coupons list grid
          service.coupons.isEmpty
              ? Center(
                  child: Text(
                    'No hay cupones creados aún.',
                    style: GoogleFonts.outfit(color: Colors.grey),
                  ),
                )
              : GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 15,
                    mainAxisSpacing: 15,
                    childAspectRatio: 2.1,
                  ),
                  itemCount: service.coupons.length,
                  itemBuilder: (context, index) {
                    final coupon = service.coupons[index];
                    return Card(
                      color: Colors.white,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  coupon.code,
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: const Color(0xFF3E2723),
                                  ),
                                ),
                                Switch(
                                  activeColor: const Color(0xFFD97706),
                                  value: coupon.isActive,
                                  onChanged: (val) {
                                    service.toggleCoupon(coupon.code);
                                  },
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Descuento: ${coupon.discountPercent.toInt()}%',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFEA580C),
                                    fontSize: 14,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: coupon.isActive ? Colors.green.shade50 : Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    coupon.isActive ? 'Activo' : 'Pausado',
                                    style: GoogleFonts.outfit(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: coupon.isActive ? Colors.green : Colors.red,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ],
      ),
    );
  }
}