import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';
import 'package:portafoliopablo/widgets/shared_section_builder.dart';

class QuienSoyScreen extends StatelessWidget {
  const QuienSoyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('¿Quién soy?'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: buildSection( 
          context,
          icon: Icons.psychology_outlined,
          color: Designer.primaryRed,
          title: '¿Quién soy?',
          content:
              '¡Hola! Soy Pablo Guevara, un simple estudiante de ingeniería. Me encanta disfrutar de los deportes con mis amigos cercanos.',
        ),
      ),
    );
  }
}