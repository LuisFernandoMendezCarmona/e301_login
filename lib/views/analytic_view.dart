import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class AnalyticView extends StatelessWidget {
  const AnalyticView({super.key});

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);

    // Calculate metrics
    final totalRevenue = service.orders.fold<double>(0.0, (sum, order) => sum + order.total);
    
    int totalBreadsSold = 0;
    for (var order in service.orders) {
      if (order.status == 'Entregado') {
        for (var item in order.items) {
          totalBreadsSold += item.quantity;
        }
      }
    }

    final activeOrdersCount = service.orders.where((o) => o.status != 'Entregado').length;

    // Top breads mock statistics (but based on current catalog)
    final List<Map<String, dynamic>> topBreads = [
      {'name': 'Concha de Vainilla', 'percent': 0.85, 'color': const Color(0xFFD97706), 'sold': '124 pzas'},
      {'name': 'Bolillo Crujiente', 'percent': 0.72, 'color': const Color(0xFFEA580C), 'sold': '98 pzas'},
      {'name': 'Croissant de Mantequilla', 'percent': 0.48, 'color': const Color(0xFF8D6E63), 'sold': '65 pzas'},
      {'name': 'Oreja Dulce', 'percent': 0.35, 'color': const Color(0xFF3E2723), 'sold': '42 pzas'},
    ];

    // Weekly sales mock statistics for custom chart
    final List<Map<String, dynamic>> weeklySales = [
      {'day': 'Lun', 'amount': 450.0},
      {'day': 'Mar', 'amount': 620.0},
      {'day': 'Mié', 'amount': 890.0},
      {'day': 'Jue', 'amount': 710.0},
      {'day': 'Vie', 'amount': 1200.0},
      {'day': 'Sáb', 'amount': 1560.0},
      {'day': 'Dom', 'amount': 1850.0},
    ];

    final maxSale = weeklySales.fold<double>(0.0, (max, day) => day['amount'] > max ? day['amount'] : max);

    return Container(
      color: const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: ListView(
        children: [
          // Header
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Reportes y Analíticas',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Análisis de ventas, producción y panes preferidos por los clientes de La Esmeralda.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Metrics row (KPIs)
          Row(
            children: [
              // KPI 1: Total Revenue
              Expanded(
                child: _buildKPICard(
                  title: 'Ingresos Totales',
                  value: '\$${totalRevenue.toStringAsFixed(2)}',
                  subtitle: 'Ventas simuladas acumuladas',
                  icon: Icons.monetization_on_outlined,
                  color: const Color(0xFF3E2723),
                  iconColor: const Color(0xFFD97706),
                ),
              ),
              const SizedBox(width: 15),
              // KPI 2: Breads Sold
              Expanded(
                child: _buildKPICard(
                  title: 'Bolsas de Pan Despachadas',
                  value: '$totalBreadsSold pzas',
                  subtitle: 'De tandas calientes entregadas',
                  icon: Icons.bakery_dining_outlined,
                  color: const Color(0xFFEA580C),
                  iconColor: const Color(0xFFFEF3C7),
                ),
              ),
              const SizedBox(width: 15),
              // KPI 3: Active Orders
              Expanded(
                child: _buildKPICard(
                  title: 'Pedidos en Horno / Espera',
                  value: '$activeOrdersCount pedidos',
                  subtitle: 'Pendientes por entregar hoy',
                  icon: Icons.hourglass_empty_outlined,
                  color: const Color(0xFFD97706),
                  iconColor: Colors.white,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Charts Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // 1. Weekly Sales Custom Chart (Pure responsive Flutter widgets)
              Expanded(
                flex: 2,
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
                          'Ingresos Semanales (Pesos)',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Comparativo de ingresos por día de la semana',
                          style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[500]),
                        ),
                        const SizedBox(height: 35),
                        
                        // Custom bar chart rendering
                        Container(
                          height: 220,
                          padding: const EdgeInsets.symmetric(horizontal: 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: weeklySales.map((dayData) {
                              final amount = dayData['amount'] as double;
                              final ratio = maxSale > 0 ? (amount / maxSale) : 0.0;
                              final barHeight = ratio * 180.0;

                              return Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  Text(
                                    '\$${amount.toInt()}',
                                    style: GoogleFonts.outfit(fontSize: 11, fontWeight: FontWeight.bold, color: const Color(0xFF3E2723)),
                                  ),
                                  const SizedBox(height: 6),
                                  AnimatedContainer(
                                    duration: const Duration(seconds: 1),
                                    width: 32,
                                    height: barHeight,
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [Color(0xFFEA580C), Color(0xFFD97706)],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(5),
                                        topRight: Radius.circular(5),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.orange.withAlpha(30),
                                          blurRadius: 4,
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    dayData['day'] as String,
                                    style: GoogleFonts.outfit(fontWeight: FontWeight.w600, color: const Color(0xFF8D6E63)),
                                  ),
                                ],
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 20),

              // 2. Top Breads Progress Bars
              Expanded(
                flex: 1,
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
                          'Panes Preferidos',
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          'Los más solicitados de esta semana',
                          style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey[500]),
                        ),
                        const SizedBox(height: 25),

                        // List of Top Breads
                        Column(
                          children: topBreads.map((bread) {
                            final double pct = bread['percent'];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        bread['name'],
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723), fontSize: 13),
                                      ),
                                      Text(
                                        bread['sold'],
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFEA580C), fontSize: 13),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Stack(
                                    children: [
                                      Container(
                                        height: 8,
                                        width: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFFFFBEB),
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      FractionallySizedBox(
                                        widthFactor: pct,
                                        child: Container(
                                          height: 8,
                                          decoration: BoxDecoration(
                                            color: bread['color'] as Color,
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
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

  Widget _buildKPICard({
    required String title,
    required String value,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color iconColor,
  }) {
    return Card(
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 2,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          border: Border(left: BorderSide(color: color, width: 6)),
        ),
        padding: const EdgeInsets.all(20),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: const Color(0xFF8D6E63),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3E2723),
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    subtitle,
                    style: GoogleFonts.outfit(
                      fontSize: 11,
                      color: Colors.grey[500],
                    ),
                  ),
                ],
              ),
            ),
            CircleAvatar(
              radius: 25,
              backgroundColor: color.withAlpha(20),
              child: Icon(icon, color: iconColor, size: 28),
            ),
          ],
        ),
      ),
    );
  }
}