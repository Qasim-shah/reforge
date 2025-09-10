import 'package:flutter/material.dart';
import 'package:reforge/models/message.dart';
import 'package:reforge/components/message_widget.dart';
import 'package:reforge/utils/ai_data.dart';

class CoachChatScreen extends StatefulWidget {
  const CoachChatScreen({super.key});

  @override
  State<CoachChatScreen> createState() => _CoachChatScreenState();
}

class _CoachChatScreenState extends State<CoachChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Message> _messages = [];

  void _handleSubmitted(String text) {
    _controller.clear();
    setState(() {
      _messages.insert(0, Message(text: text, sender: MessageSender.user));
    });
    _getAiResponse(text);
  }

  void _getAiResponse(String userQuery) {
    String? aiResponse;
    String normalizedUserQuery = userQuery.toLowerCase().trim().replaceAll(RegExp(r'[^\w\s]'), '');

    for (var aiEntry in localAiResponses) {
      for (var keyword in aiEntry.keywords) {
        String normalizedKeyword = keyword.toLowerCase().trim().replaceAll(RegExp(r'[^\w\s]'), '');
        if (normalizedUserQuery.contains(normalizedKeyword)) {
          aiResponse = aiEntry.response;
          break;
        }
      }
      if (aiResponse != null) {
        break;
      }
    }

    if (aiResponse == null) {
      // TODO: If no local match, send to Flask API (remote AI)
      aiResponse = "I'm sorry, I don't have a local answer for that. (TODO: Implement remote AI)";
    }

    setState(() {
      _messages.insert(0, Message(text: aiResponse!, sender: MessageSender.ai));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('AI Coach'),
      ),
      body: Column(
        children: <Widget>[
          Flexible(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              reverse: true,
              itemBuilder: (_, int index) => MessageWidget(message: _messages[index]),
              itemCount: _messages.length,
            ),
          ),
          const Divider(height: 1.0),
          Container(
            decoration: BoxDecoration(color: Theme.of(context).cardColor),
            child: _buildTextComposer(),
          ),
        ],
      ),
    );
  }

  Widget _buildTextComposer() {
    return IconTheme(
      data: IconThemeData(color: Theme.of(context).colorScheme.secondary),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: <Widget>[
            Flexible(
              child: TextField(
                controller: _controller,
                onSubmitted: _handleSubmitted,
                decoration: const InputDecoration.collapsed(
                    hintText: 'Ask your AI coach...'),
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 4.0),
              child: IconButton(
                icon: const Icon(Icons.send),
                onPressed: () => _handleSubmitted(_controller.text),
              ),
            ),
          ],
        ),
      ),
    );
  }
}