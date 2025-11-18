import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';
import 'package:portafoliopablo/widgets/shared_section_builder.dart';

class QueHagoScreen extends StatelessWidget {
  const QueHagoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('¿Qué hago?'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: buildSection( 
          context,
          icon: Icons.code_outlined,
          color: Designer.primaryBlue,
          title: '¿Qué hago?',
          content:
              'Actualmente, además de estudiar ingeniería de sistemas, estoy inmerso en el mundo de videojuegos y deportes. Increíblemente tengo 1000hrs en Warzone',
        ),
      ),
    );
  }
}