import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';
import 'package:portafoliopablo/widgets/shared_section_builder.dart';

class HobbiesScreen extends StatelessWidget {
  const HobbiesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Hobbies'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: buildSection( 
          context,
          icon: Icons.gamepad_outlined,
          color: Designer.primaryRed,
          title: 'Hobbies',
          content: 'Cuando no estoy conectado, me encontrarás:\n'
              '• Jugando videojuegos (Warzone rat).\n'
              '• Viendo Jugar al Barca.\n'
              '• Jugando Futsal en la UNIMAR.',
        ),
      ),
    );
  }
}