import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DashboardView extends StatefulWidget {
  const DashboardView({super.key});

  @override
  State<DashboardView> createState() => _DashboardViewState();
}

class _DashboardViewState extends State<DashboardView> {
  String searchQuery = '';
  String activeCategory = 'Todos';
  
  // Coupon state
  final TextEditingController couponController = TextEditingController();
  double discountPercent = 0.0;
  String? couponError;
  String? appliedCouponCode;

  // Checkout dialog fields
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    couponController.dispose();
    nameController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void _applyCoupon(BakeryService service) {
    final code = couponController.text.trim().toUpperCase();
    if (code.isEmpty) return;

    final index = service.coupons.indexWhere((c) => c.code == code && c.isActive);
    if (index >= 0) {
      setState(() {
        discountPercent = service.coupons[index].discountPercent;
        appliedCouponCode = code;
        couponError = null;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('¡Cupón $code aplicado! ${discountPercent.toInt()}% de descuento.'),
          backgroundColor: const Color(0xFFD97706),
        ),
      );
    } else {
      setState(() {
        discountPercent = 0.0;
        appliedCouponCode = null;
        couponError = 'Cupón inválido o expirado';
      });
    }
  }

  void _showCheckoutDialog(BuildContext context, BakeryService service) {
    if (service.cart.isEmpty) return;

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFBEB),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          title: Text(
            'Confirmar Pedido Caliente',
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
                Text(
                  'Por favor ingresa tus datos para preparar tu pan y tenerlo listo para recoger.',
                  style: GoogleFonts.outfit(color: const Color(0xFF5D4037)),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  controller: nameController,
                  validator: (value) => value == null || value.isEmpty ? 'Ingresa tu nombre' : null,
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: InputDecoration(
                    labelText: 'Nombre Completo',
                    labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                    prefixIcon: const Icon(Icons.person_outline, color: Color(0xFFD97706)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                  ),
                ),
                const SizedBox(height: 15),
                TextFormField(
                  controller: phoneController,
                  validator: (value) => value == null || value.isEmpty ? 'Ingresa tu teléfono' : null,
                  style: const TextStyle(color: Color(0xFF3E2723)),
                  decoration: InputDecoration(
                    labelText: 'Teléfono de Contacto',
                    labelStyle: const TextStyle(color: Color(0xFF8D6E63)),
                    prefixIcon: const Icon(Icons.phone_outlined, color: Color(0xFFD97706)),
                    focusedBorder: const UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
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
                backgroundColor: const Color(0xFFD97706),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  final order = service.checkout(
                    nameController.text,
                    phoneController.text,
                    discountPercent,
                  );
                  Navigator.pop(context); // Close checkout form
                  
                  // Reset coupon
                  setState(() {
                    couponController.clear();
                    discountPercent = 0.0;
                    appliedCouponCode = null;
                  });

                  _showReceiptDialog(context, order);
                }
              },
              child: Text(
                'Confirmar y Hornear',
                style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  void _showReceiptDialog(BuildContext context, BakeryOrder order) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFDF6E2), // Color papel vintage
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5),
            side: const BorderSide(color: Color(0xFFD7CCC8), width: 2),
          ),
          title: Center(
            child: Column(
              children: [
                const Icon(Icons.bakery_dining_outlined, size: 50, color: Color(0xFFEA580C)),
                const SizedBox(height: 5),
                Text(
                  'PANADERÍA LA ESMERALDA',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF2D1606),
                  ),
                ),
                Text(
                  '¡Pan caliente al instante!',
                  style: GoogleFonts.playfairDisplay(
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                    color: const Color(0xFF8D6E63),
                  ),
                ),
              ],
            ),
          ),
          content: Container(
            width: 320,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Divider(color: Color(0xFF3E2723), thickness: 1, height: 10),
                const SizedBox(height: 5),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Pedido: ${order.id}', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                    Text(
                      'Hora: ${order.date.hour.toString().padLeft(2, '0')}:${order.date.minute.toString().padLeft(2, '0')}',
                      style: GoogleFonts.outfit(color: const Color(0xFF3E2723)),
                    ),
                  ],
                ),
                Text('Cliente: ${order.customerName}', style: GoogleFonts.outfit(color: const Color(0xFF5D4037))),
                Text('Estado inicial: ¡HORNÉANDOSE!', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFEA580C))),
                const SizedBox(height: 10),
                const Divider(color: Color(0xFF3E2723), thickness: 0.5),
                const SizedBox(height: 5),
                
                // Order items list
                SizedBox(
                  height: 120,
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: order.items.length,
                    itemBuilder: (context, index) {
                      final item = order.items[index];
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 2),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              '${item.quantity}x ${item.bread.name}',
                              style: GoogleFonts.outfit(color: const Color(0xFF3E2723), fontSize: 13),
                            ),
                            Text(
                              '\$${(item.bread.price * item.quantity).toStringAsFixed(2)}',
                              style: GoogleFonts.outfit(color: const Color(0xFF3E2723), fontSize: 13),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                
                const SizedBox(height: 5),
                const Divider(color: Color(0xFF3E2723), thickness: 0.5),
                const SizedBox(height: 5),
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Total Pagado (con IVA):', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723))),
                    Text(
                      '\$${order.total.toStringAsFixed(2)}',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFD97706), fontSize: 16),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Center(
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        color: Colors.white,
                        child: const Icon(Icons.qr_code_2, size: 90, color: Colors.black),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Presenta este código al recoger tu pan.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(fontSize: 11, color: const Color(0xFF8D6E63)),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          actions: [
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF3E2723),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  nameController.clear();
                  phoneController.clear();
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Text('Listo, ¡Esperar Horno!', style: GoogleFonts.outfit(color: Colors.white)),
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);
    final size = MediaQuery.of(context).size;

    // Filtered breads
    final filteredBreads = service.breads.where((bread) {
      final matchesSearch = bread.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          bread.description.toLowerCase().contains(searchQuery.toLowerCase());
      final matchesCategory = activeCategory == 'Todos' || bread.category == activeCategory;
      return matchesSearch && matchesCategory;
    }).toList();

    return Row(
      children: [
        // LEFT CONTENT: Hero banner + filters + products catalog grid
        Expanded(
          flex: 3,
          child: Container(
            color: const Color(0xFFFDF6E2).withAlpha(120),
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                // 1. Warm Hero Banner
                Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFFEA580C), Color(0xFFD97706)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(15),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.amber.withAlpha(50),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(20),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '¡Pan Calientito Recién Horneado!',
                              style: GoogleFonts.playfairDisplay(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              'Nuestras tandas calientes salen hoy a las 7:00 AM y 5:00 PM. Haz tu pedido y recógelo recién hecho.',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                color: const Color(0xFFFFFBEB),
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 15),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(35),
                        child: Image.asset(
                          'assets/pan-de-trigo-rustico-foto-principal.jpg',
                          width: 70,
                          height: 70,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) => const CircleAvatar(
                            radius: 35,
                            backgroundColor: Color(0xFFFEF3C7),
                            child: Icon(Icons.bakery_dining_outlined, size: 40, color: Color(0xFFEA580C)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),

                // 2. Search & Category Filters Row
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        onChanged: (val) => setState(() => searchQuery = val),
                        style: const TextStyle(color: Color(0xFF3E2723)),
                        decoration: InputDecoration(
                          hintText: 'Buscar pan caliente (conchas, bolillo...)...',
                          prefixIcon: const Icon(Icons.search, color: Color(0xFFD97706)),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(color: Color(0xFFE5E7EB)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(30),
                            borderSide: const BorderSide(color: Color(0xFFD97706), width: 1.5),
                          ),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Category badges
                SizedBox(
                  height: 35,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: ['Todos', 'Pan Dulce', 'Pan Blanco', 'Repostería', 'Pasteles'].map((cat) {
                      final isSelected = activeCategory == cat;
                      return Padding(
                        padding: const EdgeInsets.only(right: 8.0),
                        child: ChoiceChip(
                          label: Text(
                            cat, 
                            style: GoogleFonts.outfit(
                              color: isSelected ? Colors.white : const Color(0xFF5D4037),
                              fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                            ),
                          ),
                          selected: isSelected,
                          selectedColor: const Color(0xFF3E2723),
                          backgroundColor: const Color(0xFFFFFBEB),
                          onSelected: (selected) {
                            if (selected) {
                              setState(() => activeCategory = cat);
                            }
                          },
                        ),
                      );
                    }).toList(),
                  ),
                ),
                const SizedBox(height: 20),

                // 3. Grid of products
                filteredBreads.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40.0),
                          child: Column(
                            children: [
                              const Icon(Icons.search_off, size: 50, color: Colors.grey),
                              const SizedBox(height: 10),
                              Text(
                                'No encontramos ningún pan con esos filtros.',
                                style: GoogleFonts.outfit(color: Colors.grey[600]),
                              ),
                            ],
                          ),
                        ),
                      )
                    : GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: size.width > 1200 ? 3 : (size.width > 800 ? 2 : 1),
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 15,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: filteredBreads.length,
                        itemBuilder: (context, index) {
                          final bread = filteredBreads[index];
                          return Card(
                            color: Colors.white,
                            elevation: 2,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                            child: Padding(
                              padding: const EdgeInsets.all(12.0),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // Product Header & Image
                                  Expanded(
                                    child: Center(
                                      child: Container(
                                        width: double.infinity,
                                        height: double.infinity,
                                        margin: const EdgeInsets.only(bottom: 8),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withAlpha(20),
                                              blurRadius: 6,
                                              offset: const Offset(0, 3),
                                            ),
                                          ],
                                        ),
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(12),
                                          child: Image.asset(
                                            bread.imagePath,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) {
                                              return Container(
                                                color: const Color(0xFFFFFBEB),
                                                child: Icon(
                                                  bread.icon, 
                                                  size: 45, 
                                                  color: bread.stock > 0 ? const Color(0xFFD97706) : Colors.grey,
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  
                                  // Details
                                  Text(
                                    bread.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.playfairDisplay(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: const Color(0xFF3E2723),
                                    ),
                                  ),
                                  Text(
                                    bread.category,
                                    style: GoogleFonts.outfit(
                                      fontSize: 12,
                                      color: const Color(0xFF8D6E63),
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    bread.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      fontSize: 11,
                                      color: Colors.grey[600],
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  
                                  // Price, Stock & Add Button
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            '\$${bread.price.toStringAsFixed(2)}',
                                            style: GoogleFonts.outfit(
                                              fontSize: 18,
                                              fontWeight: FontWeight.bold,
                                              color: const Color(0xFFEA580C),
                                            ),
                                          ),
                                          Text(
                                            bread.stock > 0 ? 'Stock: ${bread.stock} pzas' : '¡AGOTADO!',
                                            style: GoogleFonts.outfit(
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                              color: bread.stock > 10 
                                                  ? Colors.green 
                                                  : (bread.stock > 0 ? Colors.orange : Colors.red),
                                            ),
                                          ),
                                        ],
                                      ),
                                      IconButton(
                                        style: IconButton.styleFrom(
                                          backgroundColor: bread.stock > 0 ? const Color(0xFF3E2723) : Colors.grey[300],
                                          foregroundColor: Colors.white,
                                        ),
                                        onPressed: bread.stock > 0 
                                            ? () {
                                                service.addToCart(bread);
                                                ScaffoldMessenger.of(context).showSnackBar(
                                                  SnackBar(
                                                    content: Text('¡${bread.name} agregado al carrito!'),
                                                    duration: const Duration(seconds: 1),
                                                    backgroundColor: const Color(0xFF3E2723),
                                                  ),
                                                );
                                              }
                                            : null,
                                        icon: const Icon(Icons.add_shopping_cart, size: 18),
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
          ),
        ),

        // RIGHT CONTENT: Shopping Cart Panel (Hidden on extra small screens or displayed side-by-side)
        if (size.width >= 900)
          Container(
            width: 320,
            height: double.infinity,
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(left: BorderSide(color: Color(0xFFE5E7EB))),
            ),
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Tu Canasta',
                      style: GoogleFonts.playfairDisplay(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF3E2723),
                      ),
                    ),
                    const Icon(Icons.shopping_bag_outlined, color: Color(0xFFD97706)),
                  ],
                ),
                const Divider(height: 20),

                // Cart list items
                Expanded(
                  child: service.cart.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.shopping_basket_outlined, size: 60, color: Color(0xFFD7CCC8)),
                              const SizedBox(height: 10),
                              Text(
                                'Tu canasta está vacía.',
                                style: GoogleFonts.outfit(color: const Color(0xFF8D6E63)),
                              ),
                              Text(
                                'Agrega deliciosos panes.',
                                style: GoogleFonts.outfit(fontSize: 12, color: Colors.grey),
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          itemCount: service.cart.length,
                          itemBuilder: (context, index) {
                            final item = service.cart[index];
                            return Padding(
                              padding: const EdgeInsets.symmetric(vertical: 8.0),
                              child: Row(
                                children: [
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(20),
                                    child: Container(
                                      width: 40,
                                      height: 40,
                                      color: const Color(0xFFFFFBEB),
                                      child: Image.asset(
                                        item.bread.imagePath,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) => Icon(
                                          item.bread.icon, 
                                          size: 20, 
                                          color: const Color(0xFFD97706),
                                        ),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          item.bread.name,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.outfit(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 13,
                                            color: const Color(0xFF3E2723),
                                          ),
                                        ),
                                        Text(
                                          '\$${item.bread.price.toStringAsFixed(2)} c/u',
                                          style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey[600]),
                                        ),
                                      ],
                                    ),
                                  ),
                                  // Quantity changer
                                  Row(
                                    children: [
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: () => service.updateQuantity(item.bread, -1),
                                        icon: const Icon(Icons.remove_circle_outline, size: 18, color: Color(0xFF8D6E63)),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                        child: Text(
                                          '${item.quantity}',
                                          style: GoogleFonts.outfit(fontSize: 13, fontWeight: FontWeight.bold),
                                        ),
                                      ),
                                      IconButton(
                                        padding: EdgeInsets.zero,
                                        constraints: const BoxConstraints(),
                                        onPressed: () => service.updateQuantity(item.bread, 1),
                                        icon: const Icon(Icons.add_circle_outline, size: 18, color: Color(0xFFD97706)),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),

                const Divider(height: 20),

                // Coupon code field
                if (service.cart.isNotEmpty) ...[
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: couponController,
                          style: const TextStyle(color: Color(0xFF3E2723), fontSize: 13),
                          decoration: InputDecoration(
                            hintText: 'Código de cupón',
                            errorText: couponError,
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            border: const OutlineInputBorder(),
                            focusedBorder: const OutlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF3E2723),
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                        ),
                        onPressed: () => _applyCoupon(service),
                        child: const Icon(Icons.check, size: 16, color: Colors.white),
                      ),
                    ],
                  ),
                  if (appliedCouponCode != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Text(
                        'Cupón $appliedCouponCode activo (${discountPercent.toInt()}% desc.)',
                        style: GoogleFonts.outfit(fontSize: 11, color: Colors.green, fontWeight: FontWeight.bold),
                      ),
                    ),
                  const SizedBox(height: 15),
                ],

                // Totals summary
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Subtotal:', style: GoogleFonts.outfit(color: Colors.grey[700], fontSize: 13)),
                        Text('\$${service.getCartSubtotal().toStringAsFixed(2)}', style: GoogleFonts.outfit(fontSize: 13)),
                      ],
                    ),
                    if (discountPercent > 0.0) ...[
                      const SizedBox(height: 4),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text('Descuento (${discountPercent.toInt()}%):', style: GoogleFonts.outfit(color: Colors.green, fontSize: 13)),
                          Text(
                            '-\$${(service.getCartSubtotal() * (discountPercent / 100)).toStringAsFixed(2)}',
                            style: GoogleFonts.outfit(color: Colors.green, fontSize: 13),
                          ),
                        ],
                      ),
                    ],
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('IVA (16%):', style: GoogleFonts.outfit(color: Colors.grey[700], fontSize: 13)),
                        Text(
                          '\$${((service.getCartSubtotal() - (service.getCartSubtotal() * (discountPercent / 100))) * 0.16).toStringAsFixed(2)}',
                          style: GoogleFonts.outfit(fontSize: 13),
                        ),
                      ],
                    ),
                    const Divider(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Total a Pagar:', style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 15, color: const Color(0xFF3E2723))),
                        Text(
                          '\$${((service.getCartSubtotal() - (service.getCartSubtotal() * (discountPercent / 100))) * 1.16).toStringAsFixed(2)}',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 18, color: const Color(0xFFEA580C)),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 15),

                // Confirm button
                SizedBox(
                  width: double.infinity,
                  height: 45,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: service.cart.isEmpty ? Colors.grey[400] : const Color(0xFFEA580C),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      elevation: 2,
                    ),
                    onPressed: service.cart.isEmpty ? null : () => _showCheckoutDialog(context, service),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.cookie, color: Colors.white),
                        const SizedBox(width: 8),
                        Text(
                          'Confirmar Pedido Caliente',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}