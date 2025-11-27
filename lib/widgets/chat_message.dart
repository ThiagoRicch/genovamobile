import 'package:flutter/material.dart';

class ChatMessage extends StatelessWidget {
  final String usuario;
  final String resposta;
  final bool isUser;

  const ChatMessage({
    super.key,
    required this.usuario,
    required this.resposta,
    this.isUser = true,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isUser ? Colors.blue : Colors.grey[300],
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (isUser)
              Text(usuario, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white)),
            Text(resposta, style: TextStyle(color: isUser ? Colors.white : Colors.black)),
          ],
        ),
      ),
    );
  }
}
