import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';

Widget buildSection(BuildContext context,
    {required IconData icon,
    required Color color,
    required String title,
    required String content}) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Designer.darkGray,
            ),
          ),
        ],
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.only(left: 12, top: 4, bottom: 4, right: 4),
        decoration: BoxDecoration(
          border: Border(left: BorderSide(color: color, width: 3)),
        ),
        child: Text(
          content,
          style: const TextStyle(
              fontSize: 16, height: 1.5, color: Colors.black87),
        ),
      ),
    ],
  );
}