import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';

class FirmaPropiaScreen extends StatelessWidget {
  const FirmaPropiaScreen({super.key});

  final String myAvatarUrl = 'https://static.abc.es/media/historia/2020/11/14/pablo-policia-ka2--220x220@abc-kPRE--1248x698@abc.jpg';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Firma y Contacto'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage(myAvatarUrl),
                backgroundColor: Designer.lightGray,
              ),
              const SizedBox(height: 16),
              Text(
                'Pablo Guevara',
                style: const TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Designer.darkGray,
                ),
              ),
              const Text(
                'Desarrollador en Proceso',
                style: TextStyle(
                    fontSize: 18,
                    color: Designer.primaryRed,
                    fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 24),
              const Divider(),
              const SizedBox(height: 16),
              const Text(
                '¡Ashika Island!',
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.email_outlined, size: 30),
                    tooltip: 'pabloguevarae2020@gmail.com',
                    onPressed: () {},
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.code_outlined, size: 30),
                    tooltip: 'GitHub: PabloGuevaraE',
                    onPressed: () {},
                  ),
                  const SizedBox(width: 16),
                  IconButton(
                    icon: const Icon(Icons.link_outlined, size: 30),
                    tooltip: 'LinkedIn: No disponible',
                    onPressed: () {},
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}