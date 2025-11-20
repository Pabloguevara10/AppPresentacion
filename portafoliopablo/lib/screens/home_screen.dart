import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';
import 'package:portafoliopablo/routes/app_routes.dart';
import 'package:portafoliopablo/widgets/custom_home_button.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  // coloco URl del avatar
  final String avatarUrl = 'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c9/Nintendo_Switch_2_logo.svg/1024px-Nintendo_Switch_2_logo.svg.png';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Designer.lightGray,
            backgroundImage: NetworkImage(avatarUrl),
          ),
        ),
        title: const Text('Portafolio de Pablo Guevara'),
        actions: [
          IconButton(
            icon: const Icon(Icons.badge_outlined,
                color: Designer.primaryRed, size: 28),
            tooltip: 'Firma y Contacto',
            onPressed: () {
              Navigator.pushNamed(context, AppRoutes.firma);
            },
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Bienvenido a mi Portafolio',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: Designer.darkGray,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 12,
                        mainAxisSpacing: 12,
                        children: AppRoutes.menuOptions.map((option) {
                          return CustomHomeButton(option: option);
                        }).toList(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 16),
              width: double.infinity,
              color: Colors.white,
              child: const Text(
                '© 2025 Pablo Guevara - Creado con Amor :)',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}