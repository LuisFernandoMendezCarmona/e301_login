import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class ProductsView extends StatefulWidget {
  const ProductsView({super.key});

  @override
  State<ProductsView> createState() => _ProductsViewState();
}

class _ProductsViewState extends State<ProductsView> {
  String searchQuery = '';
  
  // Add/Edit bread form controllers
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final priceController = TextEditingController();
  final stockController = TextEditingController();
  final descController = TextEditingController();
  String categorySelected = 'Pan Dulce';
  IconData iconSelected = Icons.cookie_outlined;

  final List<String> categories = ['Pan Dulce', 'Pan Blanco', 'Repostería', 'Pasteles'];
  
  final Map<String, IconData> categoryIcons = {
    'Pan Dulce': Icons.cookie_outlined,
    'Pan Blanco': Icons.bakery_dining_outlined,
    'Repostería': Icons.breakfast_dining_outlined,
    'Pasteles': Icons.cake_outlined,
  };

  @override
  void dispose() {
    nameController.dispose();
    priceController.dispose();
    stockController.dispose();
    descController.dispose();
    super.dispose();
  }

  void _clearForm() {
    nameController.clear();
    priceController.clear();
    stockController.clear();
    descController.clear();
    categorySelected = 'Pan Dulce';
    iconSelected = Icons.cookie_outlined;
  }

  void _showAddEditBreadDialog(BuildContext context, BakeryService service, {BreadItem? breadToEdit}) {
    final isEditing = breadToEdit != null;
    
    if (isEditing) {
      nameController.text = breadToEdit.name;
      priceController.text = breadToEdit.price.toString();
      stockController.text = breadToEdit.stock.toString();
      descController.text = breadToEdit.description;
      categorySelected = breadToEdit.category;
      iconSelected = breadToEdit.icon;
    } else {
      _clearForm();
    }

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFFFFFBEB),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: Text(
                isEditing ? 'Editar Pan de Catálogo' : 'Agregar Nuevo Pan al Horno',
                style: GoogleFonts.playfairDisplay(
                  color: const Color(0xFF3E2723),
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Container(
                    width: 400,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextFormField(
                          controller: nameController,
                          validator: (value) => value == null || value.isEmpty ? 'Ingresa el nombre del pan' : null,
                          style: const TextStyle(color: Color(0xFF3E2723)),
                          decoration: const InputDecoration(
                            labelText: 'Nombre del Pan',
                            labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                          ),
                        ),
                        const SizedBox(height: 15),
                        DropdownButtonFormField<String>(
                          value: categorySelected,
                          style: const TextStyle(color: Color(0xFF3E2723)),
                          dropdownColor: const Color(0xFFFFFBEB),
                          decoration: const InputDecoration(
                            labelText: 'Categoría',
                            labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                          ),
                          items: categories.map((cat) {
                            return DropdownMenuItem<String>(
                              value: cat,
                              child: Text(cat),
                            );
                          }).toList(),
                          onChanged: (val) {
                            if (val != null) {
                              setDialogState(() {
                                categorySelected = val;
                                // Auto assign icon based on category selection
                                iconSelected = categoryIcons[val] ?? Icons.cookie_outlined;
                              });
                            }
                          },
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: priceController,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'Ingresa precio';
                                  if (double.tryParse(value) == null) return 'Número inválido';
                                  return null;
                                },
                                style: const TextStyle(color: Color(0xFF3E2723)),
                                decoration: const InputDecoration(
                                  labelText: 'Precio (\$)',
                                  labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                                ),
                              ),
                            ),
                            const SizedBox(width: 15),
                            Expanded(
                              child: TextFormField(
                                controller: stockController,
                                keyboardType: TextInputType.number,
                                validator: (value) {
                                  if (value == null || value.isEmpty) return 'Ingresa stock';
                                  if (int.tryParse(value) == null) return 'Número inválido';
                                  return null;
                                },
                                style: const TextStyle(color: Color(0xFF3E2723)),
                                decoration: const InputDecoration(
                                  labelText: 'Stock Inicial',
                                  labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                                  focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),
                        TextFormField(
                          controller: descController,
                          maxLines: 2,
                          style: const TextStyle(color: Color(0xFF3E2723)),
                          decoration: const InputDecoration(
                            labelText: 'Descripción del sabor / Ingredientes',
                            labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                            focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Row(
                          children: [
                            const Text('Imagen de Categoría: ', style: TextStyle(color: Color(0xFF8D6E63))),
                            const SizedBox(width: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Container(
                                width: 50,
                                height: 50,
                                color: const Color(0xFFFFFBEB),
                                child: Image.asset(
                                  categorySelected == 'Pan Dulce' ? 'assets/bread_concha.jpg' :
                                  categorySelected == 'Pan Blanco' ? 'assets/bread_bolillo.jpg' :
                                  categorySelected == 'Repostería' ? 'assets/bread_croissant.jpg' :
                                  categorySelected == 'Pasteles' ? 'assets/bread_pastel.jpg' : 'assets/bread_concha.jpg',
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) => Icon(iconSelected, color: const Color(0xFFD97706)),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _clearForm();
                  },
                  child: Text('Cancelar', style: GoogleFonts.outfit(color: const Color(0xFF8D6E63))),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3E2723),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  ),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      final name = nameController.text;
                      final price = double.parse(priceController.text);
                      final stock = int.parse(stockController.text);
                      final desc = descController.text;

                      if (isEditing) {
                        service.editBread(breadToEdit.id, name, categorySelected, price, stock, desc);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('¡${name} actualizado con éxito en el catálogo!'),
                            backgroundColor: const Color(0xFF3E2723),
                          ),
                        );
                      } else {
                        service.addBread(name, categorySelected, price, stock, desc, iconSelected);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('¡${name} agregado con éxito al catálogo!'),
                            backgroundColor: const Color(0xFFD97706),
                          ),
                        );
                      }
                      Navigator.pop(context);
                      _clearForm();
                    }
                  },
                  child: Text(
                    isEditing ? 'Guardar Cambios' : 'Hornear Pan Nuevo',
                    style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showDeleteConfirmation(BuildContext context, BakeryService service, BreadItem bread) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: const Color(0xFFFFFBEB),
          title: Text('Eliminar del Catálogo', style: GoogleFonts.playfairDisplay(color: const Color(0xFF3E2723), fontWeight: FontWeight.bold)),
          content: Text('¿Estás seguro de que deseas retirar "${bread.name}" del catálogo diario? Esta acción no se puede deshacer.', style: GoogleFonts.outfit(color: const Color(0xFF5D4037))),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancelar', style: GoogleFonts.outfit(color: const Color(0xFF8D6E63))),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),
              onPressed: () {
                service.deleteBread(bread.id);
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('"${bread.name}" ha sido retirado del catálogo.'),
                    backgroundColor: Colors.red,
                  ),
                );
              },
              child: Text('Retirar Pan', style: GoogleFonts.outfit(color: Colors.white)),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);
    final filteredBreads = service.breads.where((bread) {
      return bread.name.toLowerCase().contains(searchQuery.toLowerCase()) ||
          bread.category.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    return Container(
      color: const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Inventario de Pan',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3E2723),
                    ),
                  ),
                  Text(
                    'Controla la producción diaria, precios y existencias en el horno de La Esmeralda.',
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
                onPressed: () => _showAddEditBreadDialog(context, service),
                icon: const Icon(Icons.add, color: Colors.white),
                label: Text(
                  'Agregar Nuevo Pan',
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Search Bar
          TextField(
            onChanged: (val) => setState(() => searchQuery = val),
            style: const TextStyle(color: Color(0xFF3E2723)),
            decoration: InputDecoration(
              hintText: 'Buscar pan en inventario...',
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
          const SizedBox(height: 20),

          // Inventory Table
          Expanded(
            child: Card(
              color: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              elevation: 3,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: filteredBreads.isEmpty
                    ? Center(
                        child: Text(
                          'No hay panes en el inventario que coincidan con la búsqueda.',
                          style: GoogleFonts.outfit(color: Colors.grey),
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
                                DataColumn(label: Text('Ícono')),
                                DataColumn(label: Text('Nombre')),
                                DataColumn(label: Text('Categoría')),
                                DataColumn(label: Text('Precio')),
                                DataColumn(label: Text('Inventario')),
                                DataColumn(label: Text('Estado')),
                                DataColumn(label: Text('Acciones')),
                              ],
                              rows: filteredBreads.map((bread) {
                                final isOut = bread.stock <= 0;
                                return DataRow(
                                  cells: [
                                    DataCell(
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(20),
                                        child: Container(
                                          width: 40,
                                          height: 40,
                                          color: const Color(0xFFFFFBEB),
                                          child: Image.asset(
                                            bread.imagePath,
                                            fit: BoxFit.cover,
                                            errorBuilder: (context, error, stackTrace) => Icon(
                                              bread.icon, 
                                              color: const Color(0xFFD97706),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ),
                                    DataCell(
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            bread.name,
                                            style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFF3E2723)),
                                          ),
                                          if (bread.description.isNotEmpty)
                                            Text(
                                              bread.description,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.outfit(fontSize: 11, color: Colors.grey[500]),
                                            ),
                                        ],
                                      ),
                                    ),
                                    DataCell(Text(bread.category, style: GoogleFonts.outfit(color: const Color(0xFF5D4037)))),
                                    DataCell(
                                      Text(
                                        '\$${bread.price.toStringAsFixed(2)}',
                                        style: GoogleFonts.outfit(fontWeight: FontWeight.bold, color: const Color(0xFFEA580C)),
                                      ),
                                    ),
                                    DataCell(
                                      Text(
                                        '${bread.stock} pzas',
                                        style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold,
                                          color: isOut ? Colors.red : (bread.stock < 15 ? Colors.orange : Colors.green),
                                        ),
                                      ),
                                    ),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: isOut ? Colors.red.shade50 : Colors.green.shade50,
                                          borderRadius: BorderRadius.circular(5),
                                          border: Border.all(color: isOut ? Colors.red : Colors.green),
                                        ),
                                        child: Text(
                                          isOut ? 'Agotado' : 'Disponible',
                                          style: GoogleFonts.outfit(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                            color: isOut ? Colors.red : Colors.green,
                                          ),
                                        ),
                                      ),
                                    ),
                                    DataCell(
                                      Row(
                                        children: [
                                          IconButton(
                                            icon: const Icon(Icons.edit, color: Colors.blue),
                                            tooltip: 'Editar Pan',
                                            onPressed: () => _showAddEditBreadDialog(context, service, breadToEdit: bread),
                                          ),
                                          IconButton(
                                            icon: const Icon(Icons.delete_outline, color: Colors.red),
                                            tooltip: 'Retirar Pan',
                                            onPressed: () => _showDeleteConfirmation(context, service, bread),
                                          ),
                                        ],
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