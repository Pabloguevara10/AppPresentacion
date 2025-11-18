import 'package:flutter/material.dart' show IconData, Color;

// Me guie de la clase para manejar la navegación
class MenuOption {
  final String route;
  final String name;
  final IconData icon;
  final Color color;

  MenuOption({
    required this.route,
    required this.name,
    required this.icon,
    required this.color,
  });
}