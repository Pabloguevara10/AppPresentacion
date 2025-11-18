import 'package:flutter/material.dart';
import 'package:portafoliopablo/designer/designer.dart';

class CommentsScreen extends StatelessWidget {
  const CommentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Comentarios'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: const [
                _CommentTile(
                  username: 'StephenHAWKEYE',
                  comment: '¡Tremenda obra maestra! 20/10 y GOD',
                  avatarUrl: 'https://www.gamerevolution.com/wp-content/uploads/sites/2/2023/10/Super-Mario-Wonder-Wario-Playable-Character-Unlockable.jpg',
                ),
                _CommentTile(
                  username: 'SuperBigote666',
                  comment: '¡Excelente trabajo! Me lo quedaré para inspirarme',
                  avatarUrl: 'https://i.pinimg.com/736x/d8/2f/72/d82f728db6300b53fab01b3b238e3745.jpg',
                ),
                _CommentTile(
                  username: 'SlimShady_1206',
                  comment: 'Muy limpio. ¿Jugamos PvP?',
                  avatarUrl: 'https://www.quanticlab.com/wp-content/uploads/2024/07/Untitled-design67.jpg',
                ),
                _CommentTile(
                  username: 'Adri_Falso06',
                  comment: 'Tremenda Cagada, -10/10 y ZZZ',
                  avatarUrl:'https://img.a.transfermarkt.technology/portrait/big/342229-1682683695.jpg?lm=1'
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(12.0),
            color: Colors.white,
            child: const TextField(
              enabled: false,
              decoration: InputDecoration(
                hintText: 'Deja tu comentario...',
                filled: true,
                fillColor: Designer.lightGray,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.all(Radius.circular(12)),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: Icon(Icons.send),
              ),
            ),
          )
        ],
      ),
    );
  }
}

// Widget interno para la pantalla de comentarios
class _CommentTile extends StatelessWidget {
  final String username;
  final String comment;
  final String avatarUrl;

  const _CommentTile({
    required this.username,
    required this.comment,
    required this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(
        backgroundImage: NetworkImage(avatarUrl),
        backgroundColor: Designer.lightGray,
      ),
      title: Text(username, style: const TextStyle(fontWeight: FontWeight.bold)),
      subtitle: Text(comment),
    );
  }
}