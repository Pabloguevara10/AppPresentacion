import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';
import 'package:url_launcher/url_launcher.dart'; 

class FirmaPropiaScreen extends StatelessWidget {
  const FirmaPropiaScreen({super.key});

  final String myAvatarUrl = 'https://static.abc.es/media/historia/2020/11/14/pablo-policia-ka2--220x220@abc-kPRE--1248x698@abc.jpg';

  // 2. Función para abrir links
  Future<void> _launchURL(BuildContext context, String urlString) async {
    final Uri url = Uri.parse(urlString);
    try {
      if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
        throw Exception('No se pudo abrir $url');
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('No se pudo abrir el enlace: $e')),
        );
      }
    }
  }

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
              const Text(
                'Pablo Guevara',
                style: TextStyle(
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
                  // BOTÓN DE CORREO
                  IconButton(
                    icon: const Icon(Icons.email_outlined, size: 30),
                    tooltip: 'Enviar Correo',
                    onPressed: () {
                      // Esquema 'mailto' para abrir app de correo
                      _launchURL(context, 'mailto:pabloguevarae2020@gmail.com');
                    },
                  ),
                  const SizedBox(width: 16),
                  
                  // BOTÓN DE GITHUB
                  IconButton(
                    icon: const Icon(Icons.code_outlined, size: 30),
                    tooltip: 'Ir a GitHub',
                    onPressed: () {
                      // URL de GitHub
                      _launchURL(context, 'https://github.com/PabloGuevara10');
                    },
                  ),
                  const SizedBox(width: 16),

                  // BOTÓN DE INSTAGRAM
                  IconButton(
                    icon: const Icon(Icons.link_outlined, size: 30),
                    tooltip: 'Instagram',
                    onPressed: () {

                      _launchURL(context, 'https://www.instagram.com/pablo_guevara03');
                    },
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