import 'package:e301_login/services/bakery_service.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CategoriesView extends StatefulWidget {
  const CategoriesView({super.key});

  @override
  State<CategoriesView> createState() => _CategoriesViewState();
}

class _CategoriesViewState extends State<CategoriesView> {
  final _formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final descController = TextEditingController();
  IconData selectedIcon = Icons.cookie_outlined;

  final List<IconData> availableIcons = [
    Icons.cookie_outlined,
    Icons.bakery_dining_outlined,
    Icons.breakfast_dining_outlined,
    Icons.cake_outlined,
    Icons.donut_large_outlined,
    Icons.star_outline_outlined,
    Icons.coffee_outlined,
    Icons.icecream_outlined,
  ];

  @override
  void dispose() {
    nameController.dispose();
    descController.dispose();
    super.dispose();
  }

  void _showAddCategoryDialog(BuildContext context, List<String> categoriesList, Function(String) onAdd) {
    nameController.clear();
    descController.clear();
    selectedIcon = Icons.cookie_outlined;

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: const Color(0xFFFFFBEB),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
              title: Text(
                'Agregar Categoría de Pan',
                style: GoogleFonts.playfairDisplay(
                  color: const Color(0xFF3E2723),
                  fontWeight: FontWeight.bold,
                ),
              ),
              content: Form(
                key: _formKey,
                child: Container(
                  width: 380,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: nameController,
                        validator: (value) {
                          if (value == null || value.isEmpty) return 'Ingresa nombre';
                          if (categoriesList.contains(value)) return 'Esta categoría ya existe';
                          return null;
                        },
                        style: const TextStyle(color: Color(0xFF3E2723)),
                        decoration: const InputDecoration(
                          labelText: 'Nombre de la Categoría',
                          labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                        ),
                      ),
                      const SizedBox(height: 15),
                      TextFormField(
                        controller: descController,
                        style: const TextStyle(color: Color(0xFF3E2723)),
                        decoration: const InputDecoration(
                          labelText: 'Descripción / Características',
                          labelStyle: TextStyle(color: Color(0xFF8D6E63)),
                          focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: Color(0xFFD97706))),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Selecciona un Ícono representativo:',
                        style: TextStyle(color: Color(0xFF8D6E63), fontSize: 13),
                      ),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: availableIcons.map((icon) {
                          final isSelected = selectedIcon == icon;
                          return GestureDetector(
                            onTap: () {
                              setDialogState(() {
                                selectedIcon = icon;
                              });
                            },
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: isSelected ? const Color(0xFFD97706) : const Color(0xFFFFFBEB),
                              child: Icon(
                                icon, 
                                color: isSelected ? Colors.white : const Color(0xFF8D6E63),
                              ),
                            ),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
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
                      onAdd(nameController.text);
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('¡Categoría "${nameController.text}" agregada con éxito!'),
                          backgroundColor: const Color(0xFFD97706),
                        ),
                      );
                    }
                  },
                  child: Text('Guardar', style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final service = Provider.of<BakeryService>(context);

    // Get unique categories list from service inventory
    final List<String> categoriesList = ['Pan Dulce', 'Pan Blanco', 'Repostería', 'Pasteles'];
    for (var bread in service.breads) {
      if (!categoriesList.contains(bread.category)) {
        categoriesList.add(bread.category);
      }
    }

    final Map<String, String> categoryDescriptions = {
      'Pan Dulce': 'Panes tradicionales azucarados, cubiertas crujientes y rellenos dulces.',
      'Pan Blanco': 'Bollos, bolillos y teleras ideales para acompañar con comidas saladas.',
      'Repostería': 'Hojaldres mantecosos de estilo francés y repostería artesanal fina.',
      'Pasteles': 'Deliciosas creaciones de repostería para cumpleaños y ocasiones festivas.',
    };

    final Map<String, IconData> categoryIcons = {
      'Pan Dulce': Icons.cookie_outlined,
      'Pan Blanco': Icons.bakery_dining_outlined,
      'Repostería': Icons.breakfast_dining_outlined,
      'Pasteles': Icons.cake_outlined,
    };

    return Container(
      color: const Color(0xFFFDF6E2).withAlpha(100),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Categorías de Pan',
                    style: GoogleFonts.playfairDisplay(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF3E2723),
                    ),
                  ),
                  Text(
                    'Clasificación del catálogo de horneado en La Esmeralda.',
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
                onPressed: () => _showAddCategoryDialog(context, categoriesList, (newCat) {
                  setState(() {
                    categoryDescriptions[newCat] = descController.text.isEmpty
                        ? 'Variedad de especialidad artesanal recién horneada.'
                        : descController.text;
                    categoryIcons[newCat] = selectedIcon;
                  });
                }),
                icon: const Icon(Icons.add, color: Colors.white),
                label: Text(
                  'Nueva Categoría',
                  style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),

          // Categories Grid
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 20,
                mainAxisSpacing: 20,
                childAspectRatio: 1.15,
              ),
              itemCount: categoriesList.length,
              itemBuilder: (context, index) {
                final category = categoriesList[index];
                
                // Count how many products are under this category
                final productsCount = service.breads.where((b) => b.category == category).length;
                
                final desc = categoryDescriptions[category] ?? 'Panes artesanales horneados con ingredientes frescos.';
                final icon = categoryIcons[category] ?? Icons.bakery_dining_outlined;

                return Card(
                  color: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                  elevation: 2,
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Card Header
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            CircleAvatar(
                              radius: 25,
                              backgroundColor: const Color(0xFFFFFBEB),
                              child: Icon(icon, size: 26, color: const Color(0xFFD97706)),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF3E2723),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                '$productsCount panes',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 15),

                        // Title
                        Text(
                          category,
                          style: GoogleFonts.playfairDisplay(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF3E2723),
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Description
                        Expanded(
                          child: Text(
                            desc,
                            style: GoogleFonts.outfit(
                              fontSize: 13,
                              color: Colors.grey[600],
                            ),
                          ),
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