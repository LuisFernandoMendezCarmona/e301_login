import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CustomersView extends StatefulWidget {
  const CustomersView({super.key});

  @override
  State<CustomersView> createState() => _CustomersViewState();
}

class _CustomersViewState extends State<CustomersView> {
  String searchQuery = '';
  String statusFilter = 'Todos';

  final List<String> statuses = ['Todos', 'En Horno', 'Listo para Recoger', 'Entregado'];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'En Horno':
        return Colors.orange;
      case 'Listo para Recoger':
        return const Color(0xFFD97706); // Dorado
      case 'Entregado':
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  Color _getStatusBgColor(String status) {
    switch (status) {
      case 'En Horno':
        return Colors.orange.shade50;
      case 'Listo para Recoger':
        return const Color(0xFFFFFBEB);
      case 'Entregado':
        return Colors.green.shade50;
      default:
        return Colors.grey.shade50;
    }
  }

  void _showOrderDetailsDialog(BuildContext context, BakeryOrder order) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFBEB),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(
            'Detalles del Pedido ${order.id}',
            style: GoogleFonts.playfairDisplay(
              color: const Color(0xFF3E2723),
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Container(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Cliente: ${order.customerName}', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                    Text('Tel: ${order.customerPhone}', style: GoogleFonts.outfit(color: const Color(0xFF5D4037))),
                  ],
                ),
                const SizedBox(height: 5),
                Text(
                  'Fecha: ${order.date.day}/${order.date.month}/${order.date.year} a las ${order.date.hour.toString().padLeft(2, '0')}:${order.date.minute.toString().padLeft(2, '0')}',
                  style: GoogleFonts.outfit(color: Colors.grey[600], fontSize: 12),
                ),
                const Divider(height: 20),
                Text('Productos Horneados:', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                const SizedBox(height: 8),
                
                // Items List
                SizedBox(
                  height: 150,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: order.items.length,
                    itemBuilder: (context, index) {
                      final item = order.items[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item.quantity}x ${item.bread.name} (${item.bread.category})',
                              style: GoogleFonts.outfit(color: const Color(0xFF5D4037)),
                            ),
                            Text(
                              '\$${(item.bread.price * item.quantity).toStringAsFixed(2)}',
                              style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723)),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                const Divider(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Pagado (IVA Incl.):', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                    Text(
                      '\$${order.total.toStringAsFixed(2)}',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFEA580C), fontSize: 16),
                    ),
                  ],
                ),
              ],
            ),
          ),
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF3E2723)),
              onPressed: () => Navigator.pop(context),
              child: Text('Cerrar', style: GoogleFonts.outfit(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);

    // Apply filters
    final filteredOrders = service.orders.where((order) {
      final matchesSearch = order.customerName.toLowerCase().contains(searchQuery.toLowerCase()) ||
          order.id.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesStatus = statusFilter == 'Todos' || order.status == statusFilter;
      return matchesSearch && matchesStatus;
    }).toList();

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
                'Pedidos de Clientes',
                style: GoogleFonts.playfairDisplay(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF3E2723),
                ),
              ),
              Text(
                'Monitorea y despacha las compras de pan en tiempo real. Sincronizado directamente con la tienda.',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  color: const Color(0xFF8D6E63),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Filters Row (Search bar + status dropdown filter)
          Row(
            children: [
              Expanded(
                flex: 2,
                child: TextField(
                  onChanged: (val) => setState(() => searchQuery = val),
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: InputDecoration(
                    hintText: 'Buscar pedido por cliente o ID...',
                    prefixIcon: const Icon(Icons.search, color: Color(0xFF8D6E63)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFD97706)),
                    ),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                flex: 1,
                child: DropdownButtonFormField<String>(
                  value: statusFilter,
                  dropdownColor: Colors.white,
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: InputDecoration(
                    labelText: 'Filtrar por Estado',
                    labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                    ),
                  ),
                  items: statuses.map((status) {
                    return DropdownMenuItem(value: status, child: Text(status));
                  }).toList(),
                  onChanged: (val) {
                    if (val != null) {
                      setState(() => statusFilter = val);
                    }
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // Orders Table List
          Expanded(
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: filteredOrders.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.shopping_basket_outlined, size: 50, color: Colors.grey),
                            const SizedBox(height: 10),
                            Text(
                              'No se encontraron pedidos con estas características.',
                              style: GoogleFonts.outfit(color: Colors.grey),
                            ),
                          ],
                        ),
                      )
                    : SingleChildScrollView(
                        scrollDirection: Axis.vertical,
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Container(
                            width: MediaQuery.of(context).size.width - 280,
                            child: DataTable(
                              headingRowColor: WidgetStateProperty.all(const Color(0xFF3E2723)),
                              headingTextStyle: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                              dataRowMinHeight: 55,
                              dataRowMaxHeight: 65,
                              columns: const [
                                DataColumn(label: Text('ID Pedido')),
                                DataColumn(label: Text('Cliente')),
                                DataColumn(label: Text('Teléfono')),
                                DataColumn(label: Text('Fecha y Hora')),
                                DataColumn(label: Text('Artículos')),
                                DataColumn(label: Text('Total')),
                                DataColumn(label: Text('Estado de Preparación')),
                                DataColumn(label: Text('Acciones')),
                              ],
                              rows: filteredOrders.map((order) {
                                // Calculate total quantity of items
                                final itemsCount = order.items.fold<int>(0, (sum, item) => sum + item.quantity);
                                
                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(
                                        order.id, 
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))
                                      )
                                    ),
                                    DataCell(Text(order.customerName, style: GoogleFonts.outfit(color: const Color(0xFF5D4037)))),
                                    DataCell(Text(order.customerPhone, style: GoogleFonts.outfit(color: const Color(0xFF5D4037)))),
                                    DataCell(
                                      Text(
                                        '${order.date.day}/${order.date.month} - ${order.date.hour.toString().padLeft(2, '0')}:${order.date.minute.toString().padLeft(2, '0')}',
                                        style: GoogleFonts.outfit(),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        '$itemsCount panes',
                                        style: GoogleFonts.outfit(),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        '\$${order.total.toStringAsFixed(2)}',
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFEA580C)),
                                      ),
                                    ),
                                    DataCell(
                                      DropdownButton<String>(
                                        value: order.status,
                                        dropdownColor: Colors.white,
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: _getStatusColor(order.status)),
                                        underline: Container(),
                                        items: ['En Horno', 'Listo para Recoger', 'Entregado'].map((status) {
                                          return DropdownMenuItem(
                                            value: status,
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                              decoration: BoxDecoration(
                                                color: _getStatusBgColor(status),
                                                borderRadius: BorderRadius.circular(5),
                                                border: Border.all(color: _getStatusColor(status)),
                                              ),
                                              child: Text(status),
                                            ),
                                          );
                                        }).toList(),
                                        onChanged: (newStatus) {
                                          if (newStatus != null) {
                                            service.updateOrderStatus(order.id, newStatus);
                                            ScaffoldMessenger.of(context).showSnackBar(
                                              SnackBar(
                                                content: Text('Pedido ${order.id} actualizado a "$newStatus"'),
                                                backgroundColor: _getStatusColor(newStatus),
                                              ),
                                            );
                                          }
                                        },
                                      ),
                                    ),
                                    DataCell(
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: const Color(0xFF3E2723),
                                          padding: const EdgeInsets.symmetric(horizontal: 12),
                                        ),
                                        onPressed: () => _showOrderDetailsDialog(context, order),
                                        child: Text('Ver Detalle', style: GoogleFonts.outfit(color: Colors.white, fontSize: 12)),
                                      ),
                                    ),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        ),
                      ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}