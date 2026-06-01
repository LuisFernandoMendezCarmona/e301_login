import 'package:e301_login/providers/auth_provider.dart';
import 'package:e301_login/providers/sidemenu_provider.dart';
import 'package:e301_login/router/router.dart';
import 'package:e301_login/services/navigation_service.dart';
import 'package:e301_login/ui/shared/widgets/logo.dart';
import 'package:e301_login/ui/shared/widgets/menu_item.dart';
import 'package:e301_login/ui/shared/widgets/text_separator.dart';
import 'package:fluro/fluro.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  void navigateTo(String routeName){
    NavigationService.navigationTo(routeName);
    SidemenuProvider.closeMenu();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      height: double.infinity, // Ocupa toda la altura de la pantalla
      decoration: buildBoxDecoration(),
      child: ListView(
        physics: const ClampingScrollPhysics(),
        children: [
          // LOGO DE LA PANADERÍA
          const Logo(),
          const SizedBox(height: 30,),
          
          const TextSeparator(text: 'Principal'),
          MenuItem(
            text: 'Tienda / Comprar', 
            icon: Icons.storefront_outlined, 
            onPressed: () => navigateTo(Flurorouter.dashboardRoute),
          ),
          MenuItem(
            text: 'Reporte de Ventas', 
            icon: Icons.bar_chart_outlined, 
            onPressed: () => navigateTo(Flurorouter.analyticRoute),
          ),
          MenuItem(
            text: 'Categorías de Pan', 
            icon: Icons.bakery_dining_outlined, 
            onPressed: () => navigateTo(Flurorouter.categoriesRoute),
          ),
          MenuItem(
            text: 'Inventario de Pan', 
            icon: Icons.inventory_2_outlined, 
            onPressed: () => navigateTo(Flurorouter.productsRoute),
          ),
          MenuItem(
            text: 'Ofertas y Cupones', 
            icon: Icons.local_offer_outlined, 
            onPressed: () => navigateTo(Flurorouter.discountsRoute),
          ),    
          MenuItem(
            text: 'Pedidos Activos', 
            icon: Icons.delivery_dining_outlined, 
            onPressed: () => navigateTo(Flurorouter.customersRoute),
          ),  
          
          const SizedBox(height: 20,),   
          const TextSeparator(text: 'Servicios del Horno'),
          MenuItem(
            text: 'Alertas de Horno', 
            icon: Icons.notification_important_outlined, 
            onPressed: () => navigateTo(Flurorouter.marketingRoute),
          ),
          MenuItem(
            text: 'Pan de Temporada', 
            icon: Icons.star_outline_outlined, 
            onPressed: () => navigateTo(Flurorouter.campeingRoute),
          ),
          MenuItem(
            text: 'Ajustes de Horno', 
            icon: Icons.settings_outlined, 
            onPressed: () => navigateTo(Flurorouter.blackRoute),
          ),
          MenuItem(
            text: 'Galería de Fotos', 
            icon: Icons.photo_library_outlined, 
            onPressed: () => navigateTo(Flurorouter.iconsRoute),
          ),
          
          const SizedBox(height: 10),
          const Divider(color: Color(0xFF8D6E63), thickness: 0.5, indent: 20, endIndent: 20),
          const SizedBox(height: 10),
          
          MenuItem(
            text: 'Cerrar Sesión', 
            icon: Icons.exit_to_app_outlined, 
            onPressed: () {
              Provider.of<AuthProvider>(context, listen: false).logout();
            },
          ),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  BoxDecoration buildBoxDecoration() => const BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [Color(0xFF2A1508), Color(0xFF1E0E05)], // Gradiente de madera/chocolate premium
    ),
    boxShadow: [
      BoxShadow(
        color: Colors.black45,
        blurRadius: 10,
      )
    ]
  );
}