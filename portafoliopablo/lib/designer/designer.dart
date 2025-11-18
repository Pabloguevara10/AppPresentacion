import 'package:flutter/material.dart';

class Designer {
  // Colores principales de Nintendo Switch (Proporcionados por Gemini AI)
  static const Color primaryRed = Color(0xffe60012);
  static const Color primaryBlue = Color(0xff00b2e3);
  static const Color lightGray = Color(0xfff5f5f5);
  static const Color darkGray = Color(0xff333333);

  // Definición de mi tema
  static final ThemeData switchTheme = ThemeData(
    useMaterial3: true,
    scaffoldBackgroundColor: lightGray,
    primaryColor: primaryRed,
    fontFamily: 'Inter',

    // Configuración del AppBar
    appBarTheme: const AppBarTheme(
      backgroundColor: Colors.white,
      foregroundColor: darkGray,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: darkGray,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    ),

    // Configuración de botones
    iconButtonTheme: IconButtonThemeData(
      style: ButtonStyle(
        iconColor: WidgetStateProperty.all(darkGray),
      ),
    ),
  );
}