import 'package:e301_login/layouts/auth/auth_layout.dart';
import 'package:e301_login/layouts/dashboard/dashboard_layout.dart';
import 'package:e301_login/layouts/splash_layout.dart';
import 'package:e301_login/providers/auth_provider.dart';
import 'package:e301_login/router/router.dart';
import 'package:e301_login/services/local_storage.dart';
import 'package:e301_login/services/navigation_service.dart';
import 'package:e301_login/services/bakery_service.dart'; // Importa el BakeryService
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() async {
  Flurorouter.configRoutes();
  await LocalStorage.configPrefs();
  runApp(AppState());
}

  class AppState extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => AuthProvider()),
        ChangeNotifierProvider(
          lazy: false,
          create: (_) => BakeryService()), // Registro del servicio de panadería
      ],
      child: MainApp(),
    );
  }
  }

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Admin Dashboard',
      initialRoute: '/',
      onGenerateRoute: Flurorouter.router.generator,
      navigatorKey: NavigationService.navigatorKey,
      builder: (_, child) {
        final authProvider = Provider.of<AuthProvider>(context);
        if (authProvider.authStatus == AuthStatus.checking) {
          return SplashLayout();
        }
        if (authProvider.authStatus == AuthStatus.authenticated) {
          return DashboardLayout(child: child!);
        }else {
          return AuthLayout(child: child!);
        }
      },
      theme: ThemeData.light().copyWith(
        scrollbarTheme: ScrollbarThemeData().copyWith(
          thumbColor: WidgetStateProperty.all(
            Colors.blueGrey.withAlpha(100)),
        ),
        ),
    );
  }
}