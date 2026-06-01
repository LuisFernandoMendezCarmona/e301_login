import 'package:flutter/material.dart';

class BreadItem {
  final String id;
  String name;
  String category;
  double price;
  int stock;
  String description;
  IconData icon;
  String imagePath;

  BreadItem({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.stock,
    required this.description,
    required this.icon,
    required this.imagePath,
  });
}

class CartItem {
  final BreadItem bread;
  int quantity;

  CartItem({
    required this.bread,
    required this.quantity,
  });
}

class BakeryOrder {
  final String id;
  final String customerName;
  final String customerPhone;
  final List<CartItem> items;
  final double total;
  final DateTime date;
  String status; // 'En Horno', 'Listo para Recoger', 'Entregado'

  BakeryOrder({
    required this.id,
    required this.customerName,
    required this.customerPhone,
    required this.items,
    required this.total,
    required this.date,
    required this.status,
  });
}

class Coupon {
  final String code;
  final double discountPercent;
  bool isActive;

  Coupon({
    required this.code,
    required this.discountPercent,
    this.isActive = true,
  });
}

class BakeryService extends ChangeNotifier {
  // Singleton instance
  static final BakeryService _instance = BakeryService._internal();
  factory BakeryService() => _instance;
  BakeryService._internal();

  // Active Category filter
  String selectedCategory = 'Todos';

  // 1. Bread Inventory List
  List<BreadItem> breads = [
    BreadItem(
      id: '1',
      name: 'Concha de Vainilla',
      category: 'Pan Dulce',
      price: 12.0,
      stock: 45,
      description: 'El clásico pan dulce mexicano con una cubierta crujiente de vainilla.',
      icon: Icons.cookie_outlined,
      imagePath: 'assets/pan-mexicano-1.jpg',
    ),
    BreadItem(
      id: '2',
      name: 'Bolillo Crujiente',
      category: 'Pan Blanco',
      price: 5.0,
      stock: 120,
      description: 'Pan crujiente por fuera y suave por dentro, ideal para tortas o con frijoles.',
      icon: Icons.bakery_dining_outlined,
      imagePath: 'assets/pan-de-trigo-rustico-foto-principal.jpg',
    ),
    BreadItem(
      id: '3',
      name: 'Croissant de Mantequilla',
      category: 'Repostería',
      price: 22.0,
      stock: 30,
      description: 'Hojaldrado francés tradicional con un intenso y delicioso sabor a mantequilla pura.',
      icon: Icons.breakfast_dining_outlined,
      imagePath: 'assets/QmHB4VlsN_2000x1500__1.jpg',
    ),
    BreadItem(
      id: '4',
      name: 'Oreja Dulce',
      category: 'Pan Dulce',
      price: 15.0,
      stock: 25,
      description: 'Hojaldre crujiente caramelizado en forma de oreja tradicional.',
      icon: Icons.cookie_outlined,
      imagePath: 'assets/ingredientes-para-hacer-pan-de-panaderia.jpg',
    ),
    BreadItem(
      id: '5',
      name: 'Pastel de Tres Leches',
      category: 'Pasteles',
      price: 320.0,
      stock: 5,
      description: 'Exquisito pastel húmedo bañado en tres leches, relleno de durazno y crema batida.',
      icon: Icons.cake_outlined,
      imagePath: 'assets/63APND198_1.jpg',
    ),
    BreadItem(
      id: '6',
      name: 'Donas de Chocolate',
      category: 'Pan Dulce',
      price: 14.0,
      stock: 40,
      description: 'Dona esponjosa con una generosa cobertura de chocolate semiamargo y chispas.',
      icon: Icons.donut_large_outlined,
      imagePath: 'assets/tipos-de-pan.jpg',
    ),
    BreadItem(
      id: '7',
      name: 'Cuerno de Mantequilla',
      category: 'Pan Dulce',
      price: 13.0,
      stock: 35,
      description: 'Clásico pan esponjoso en forma de cuerno con notas deliciosas de mantequilla.',
      icon: Icons.bakery_dining_outlined,
      imagePath: 'assets/we_love_bread_image.jpg',
    ),
  ];

  // 2. Active Customer Orders List
  List<BakeryOrder> orders = [
    BakeryOrder(
      id: 'ORD-5491',
      customerName: 'Juan Pérez',
      customerPhone: '555-123-4567',
      items: [
        CartItem(
          bread: BreadItem(id: '1', name: 'Concha de Vainilla', category: 'Pan Dulce', price: 12.0, stock: 45, description: '', icon: Icons.cookie, imagePath: 'assets/pan-mexicano-1.jpg'),
          quantity: 5
        ),
        CartItem(
          bread: BreadItem(id: '2', name: 'Bolillo Crujiente', category: 'Pan Blanco', price: 5.0, stock: 120, description: '', icon: Icons.bakery_dining, imagePath: 'assets/pan-de-trigo-rustico-foto-principal.jpg'),
          quantity: 10
        ),
      ],
      total: 110.0,
      date: DateTime.now().subtract(const Duration(minutes: 45)),
      status: 'Listo para Recoger',
    ),
    BakeryOrder(
      id: 'ORD-8712',
      customerName: 'María Rodríguez',
      customerPhone: '555-987-6543',
      items: [
        CartItem(
          bread: BreadItem(id: '3', name: 'Croissant de Mantequilla', category: 'Repostería', price: 22.0, stock: 30, description: '', icon: Icons.breakfast_dining, imagePath: 'assets/QmHB4VlsN_2000x1500__1.jpg'),
          quantity: 4
        ),
        CartItem(
          bread: BreadItem(id: '5', name: 'Pastel de Tres Leches', category: 'Pasteles', price: 320.0, stock: 5, description: '', icon: Icons.cake, imagePath: 'assets/63APND198_1.jpg'),
          quantity: 1
        ),
      ],
      total: 408.0,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      status: 'Entregado',
    ),
  ];

  // 3. Coupon List
  List<Coupon> coupons = [
    Coupon(code: 'ESMERALDA10', discountPercent: 10.0),
    Coupon(code: 'PANDULCE20', discountPercent: 20.0),
    Coupon(code: 'DESCUENTOBOLILLO', discountPercent: 15.0),
  ];

  // Shopping Cart state
  List<CartItem> cart = [];

  // Theme configuration: 'trigo' (Modo Claro) o 'horno' (Modo Oscuro)
  String activeTheme = 'trigo';

  // --- ACTIONS ---

  void toggleTheme() {
    activeTheme = activeTheme == 'trigo' ? 'horno' : 'trigo';
    notifyListeners();
  }

  void addToCart(BreadItem bread) {
    // Check if already in cart
    final index = cart.indexWhere((item) => item.bread.id == bread.id);
    if (index >= 0) {
      if (cart[index].quantity < bread.stock) {
        cart[index].quantity++;
      }
    } else {
      cart.add(CartItem(bread: bread, quantity: 1));
    }
    notifyListeners();
  }

  void removeFromCart(BreadItem bread) {
    cart.removeWhere((item) => item.bread.id == bread.id);
    notifyListeners();
  }

  void updateQuantity(BreadItem bread, int change) {
    final index = cart.indexWhere((item) => item.bread.id == bread.id);
    if (index >= 0) {
      final newQty = cart[index].quantity + change;
      if (newQty <= 0) {
        cart.removeAt(index);
      } else if (newQty <= bread.stock) {
        cart[index].quantity = newQty;
      }
    }
    notifyListeners();
  }

  void clearCart() {
    cart.clear();
    notifyListeners();
  }

  double getCartSubtotal() {
    double subtotal = 0;
    for (var item in cart) {
      subtotal += item.bread.price * item.quantity;
    }
    return subtotal;
  }

  // Place simulated order
  BakeryOrder checkout(String customerName, String customerPhone, double discountPercent) {
    final double subtotal = getCartSubtotal();
    final double discount = subtotal * (discountPercent / 100);
    final double finalTotal = (subtotal - discount) * 1.16; // Con IVA

    final newOrder = BakeryOrder(
      id: 'ORD-${(1000 + (orders.length * 27) + DateTime.now().millisecond % 8999)}',
      customerName: customerName,
      customerPhone: customerPhone,
      items: List.from(cart),
      total: double.parse(finalTotal.toStringAsFixed(2)),
      date: DateTime.now(),
      status: 'En Horno',
    );

    // Deduct stock
    for (var cartItem in cart) {
      final breadIndex = breads.indexWhere((b) => b.id == cartItem.bread.id);
      if (breadIndex >= 0) {
        breads[breadIndex].stock -= cartItem.quantity;
        if (breads[breadIndex].stock < 0) breads[breadIndex].stock = 0;
      }
    }

    orders.add(newOrder);
    clearCart();
    notifyListeners();
    return newOrder;
  }

  // Add Bread inventory item
  void addBread(String name, String category, double price, int stock, String description, IconData icon, [String? imagePath]) {
    String finalImagePath = imagePath ?? _getDefaultImagePathForCategory(category);
    final newBread = BreadItem(
      id: '${breads.length + 1}',
      name: name,
      category: category,
      price: price,
      stock: stock,
      description: description,
      icon: icon,
      imagePath: finalImagePath,
    );
    breads.add(newBread);
    notifyListeners();
  }

  // Edit Bread
  void editBread(String id, String name, String category, double price, int stock, String description, [String? imagePath]) {
    final index = breads.indexWhere((b) => b.id == id);
    if (index >= 0) {
      breads[index].name = name;
      if (imagePath != null) {
        breads[index].imagePath = imagePath;
      } else if (breads[index].category != category) {
        breads[index].imagePath = _getDefaultImagePathForCategory(category);
      }
      breads[index].category = category;
      breads[index].price = price;
      breads[index].stock = stock;
      breads[index].description = description;
      notifyListeners();
    }
  }

  String _getDefaultImagePathForCategory(String category) {
    switch (category) {
      case 'Pan Dulce':
        return 'assets/pan-mexicano-1.jpg';
      case 'Pan Blanco':
        return 'assets/pan-de-trigo-rustico-foto-principal.jpg';
      case 'Repostería':
        return 'assets/QmHB4VlsN_2000x1500__1.jpg';
      case 'Pasteles':
        return 'assets/63APND198_1.jpg';
      default:
        return 'assets/tipos-de-pan.jpg';
    }
  }

  // Delete Bread
  void deleteBread(String id) {
    breads.removeWhere((b) => b.id == id);
    notifyListeners();
  }

  // Update order status
  void updateOrderStatus(String orderId, String newStatus) {
    final index = orders.indexWhere((o) => o.id == orderId);
    if (index >= 0) {
      orders[index].status = newStatus;
      notifyListeners();
    }
  }

  // Add Coupon
  void addCoupon(String code, double discountPercent) {
    coupons.add(Coupon(code: code.toUpperCase(), discountPercent: discountPercent));
    notifyListeners();
  }

  // Toggle Coupon Active Status
  void toggleCoupon(String code) {
    final index = coupons.indexWhere((c) => c.code == code);
    if (index >= 0) {
      coupons[index].isActive = !coupons[index].isActive;
      notifyListeners();
    }
  }
}
