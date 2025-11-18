import 'package:flutter/material.dart';
import 'package:portafoliopablo/models/menu_options.dart';
import 'package:portafoliopablo/screens/screens.dart';
import 'package:portafoliopablo/designer/designer.dart';

class AppRoutes {
  // Nombres de las rutas
  static const String home = '/home';
  static const String sobreMi = '/sobreMi';
  static const String comments = '/comments';
  static const String firma = '/firma';
  
  // Nuevas rutas para el submenú
  static const String quienSoy = '/who_am_i';
  static const String queHago = '/what_i_do';
  static const String hobbies = '/hobbies';

  // Mapa de todas las rutas
  static Map<String, Widget Function(BuildContext)> routes = {
    home: (context) => const HomeScreen(),
    sobreMi: (context) => const SobreMiMenuScreen(),
    comments: (context) => const CommentsScreen(),
    firma: (context) => const FirmaPropiaScreen(),
    quienSoy: (context) => const QuienSoyScreen(),
    queHago: (context) => const QueHagoScreen(),
    hobbies: (context) => const HobbiesScreen(),
  };

  // Lista de opciones del menú principal
  static final List<MenuOption> menuOptions = [
    MenuOption(
      route: sobreMi,
      name: 'Sobre mí',
      icon: Icons.person_outline,
      color: Designer.primaryRed,
    ),
    MenuOption(
      route: comments,
      name: 'Comentarios',
      icon: Icons.chat_bubble_outline,
      color: Designer.primaryBlue,
    ),
  ];

  // Lista de opciones para el submenú
  static final List<MenuOption> sobreMiOptions = [
    MenuOption(
      route: quienSoy,
      name: '¿Quién soy?',
      icon: Icons.psychology_outlined,
      color: Designer.primaryRed,
    ),
    MenuOption(
      route: queHago,
      name: '¿Qué hago?',
      icon: Icons.code_outlined,
      color: Designer.primaryBlue,
    ),
    MenuOption(
      route: hobbies,
      name: 'Hobbies',
      icon: Icons.gamepad_outlined,
      color: Designer.primaryRed,
    ),
  ];
}