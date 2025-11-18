import 'package:flutter/material.dart';
import 'package:portafoliopablo/routes/app_routes.dart';
import 'package:portafoliopablo/designer/designer.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Portafolio Pablo',
      theme: Designer.switchTheme,
      // Ruta inicial
      initialRoute: AppRoutes.home,
      // Define todas las rutas
      routes: AppRoutes.routes,
    );
  }
}