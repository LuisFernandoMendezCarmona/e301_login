
import 'package:e301_login/providers/auth_provider.dart';
import 'package:e301_login/views/analytic_view.dart';
import 'package:e301_login/views/black_view.dart';
import 'package:e301_login/views/campeing_view.dart';
import 'package:e301_login/views/categories_view.dart';
import 'package:e301_login/views/customers_view.dart';
import 'package:e301_login/views/dashboard_view.dart';
import 'package:e301_login/views/discounts_view.dart';
import 'package:e301_login/views/icons_view.dart';
import 'package:e301_login/views/login_view.dart';
import 'package:e301_login/views/marketing_view.dart';
import 'package:e301_login/views/products_view.dart';
import 'package:fluro/fluro.dart';
import 'package:provider/provider.dart';

class DashboardHandlers {
  static Handler dashboard = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return DashboardView();
      }else{
        return LoginView();
      }
  });
    static Handler analytic = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return AnalyticView();
      }else{
        return LoginView();
      }
  });
  static Handler categories = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return CategoriesView();
      }else{
        return LoginView();
      }
  });
  static Handler products = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return ProductsView();
      }else{
        return LoginView();
      }
  });
    static Handler discounts = Handler(
      handlerFunc: (context, parameters) {
          final authProvider = Provider.of<AuthProvider>(context!);
        if (authProvider.authStatus == AuthStatus.authenticated) {
          return DiscountsView();
        }else{
          return LoginView();
        }
    });


  static Handler icons = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return IconsView();
      }else{
        return LoginView();
      }
  });
  static Handler marketing = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return MarketingView();
      }else{
        return LoginView();
      }
  });
  static Handler campeing = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return CampeingView();
      }else{
        return LoginView();
      }
  });
  static Handler black = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return BlackView();
      }else{
        return LoginView();
      }
  });
  static Handler customers = Handler(
    handlerFunc: (context, parameters) {
        final authProvider = Provider.of<AuthProvider>(context!);
      if (authProvider.authStatus == AuthStatus.authenticated) {
        return CustomersView();
      }else{
        return LoginView();
      }
  });
}