import 'package:flutter/material.dart';
import 'package:portafoliopablo/models/menu_options.dart';
import 'package:portafoliopablo/screens/screens.dart';
import 'package:portafoliopablo/designer/designer.dart';

class AppRoutes {
  // Nombres de las rutas
  static const String home = '/home';
  static const String firma = '/firma';


  // Mapa de todas las rutas de la aplicación
  static Map<String, Widget Function(BuildContext)> routes = {
    home: (context) => const HomeScreen(),
    firma: (context) => const FirmaPropiaScreen(),
  };
}