import 'package:flutter/material.dart';
import 'package:portafoliopablo/routes/app_routes.dart';
import 'package:portafoliopablo/widgets/custom_home_button.dart';

// (Esta pantalla reemplaza la antigua AboutScreen)

class SobreMiMenuScreen extends StatelessWidget {
  const SobreMiMenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Sobre Mí'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: AppRoutes.sobreMiOptions.map((option) {
            return CustomHomeButton(option: option);
          }).toList(),
        ),
      ),
    );
  }
}