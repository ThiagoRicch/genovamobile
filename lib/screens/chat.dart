import 'package:flutter/material.dart';
import '../services/supabase_service.dart';
import '../widgets/chat_message.dart';

class ChatScreen extends StatefulWidget {
  final String userId;
  const ChatScreen({super.key, required this.userId});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  List<Map<String, dynamic>> messages = [];

  @override
  void initState() {
    super.initState();
    loadMessages();
  }

  void loadMessages() async {
    final data = await SupabaseService.getChatHistory(widget.userId);
    setState(() => messages = data);
  }

  void sendMessage() async {
    if (_controller.text.isEmpty) return;
    final userMsg = _controller.text;
    final aiResp = 'Resposta automática para: $userMsg';
    await SupabaseService.addChatMessage(widget.userId, userMsg, aiResp);
    _controller.clear();
    loadMessages();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GenovaIA Chat')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8),
              itemCount: messages.length,
              itemBuilder: (_, index) => ChatMessage(
                usuario: messages[index]['user_message'],
                resposta: messages[index]['ai_response'],
                isUser: true,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(hintText: 'Digite sua mensagem'),
                  ),
                ),
                IconButton(onPressed: sendMessage, icon: const Icon(Icons.send)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
