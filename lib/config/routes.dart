import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
// Importe les autres écrans quand tu les auras créés

class AppRoutes {
  static const String home = '/';
  static const String restaurantDetails = '/restaurant-details';
  static const String cart = '/cart';
  // Ajoute les autres routes ici

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      // Ajoute les autres cases ici
      default:
        return MaterialPageRoute(builder: (_) => const HomePage());
    }
  }
}