import 'package:flutter/material.dart';
import 'package:portafoliopablo/models/menu_options.dart';
import 'package:portafoliopablo/designer/designer.dart';

class CustomHomeButton extends StatelessWidget {
  final MenuOption option;

  const CustomHomeButton({super.key, required this.option});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: () {
          Navigator.pushNamed(context, option.route);
        },
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              option.icon,
              size: 60,
              color: option.color,
            ),
            const SizedBox(height: 12),
            Text(
              option.name,
              style: const TextStyle(
                color: Designer.darkGray,
                fontSize: 16,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}