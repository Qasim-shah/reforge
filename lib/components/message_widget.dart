
// lib/components/message_widget.dart

import 'package:flutter/material.dart';
import 'package:reforge/models/message.dart';

class MessageWidget extends StatelessWidget {
  const MessageWidget({super.key, required this.message});

  final Message message;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: message.sender == MessageSender.user
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        children: <Widget>[
          if (message.sender == MessageSender.ai)
            Container(
              margin: const EdgeInsets.only(right: 16.0),
              child: const CircleAvatar(child: Text('AI')),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: message.sender == MessageSender.user
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  message.sender == MessageSender.user ? 'You' : 'AI Coach',
                  style: Theme.of(context).textTheme.titleSmall,
                ),
                Container(
                  margin: const EdgeInsets.only(top: 5.0),
                  padding: const EdgeInsets.all(10.0),
                  decoration: BoxDecoration(
                    color: message.sender == MessageSender.user
                        ? Colors.blue[700]
                        : Colors.grey[800],
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                  child: Text(message.text),
                ),
              ],
            ),
          ),
          if (message.sender == MessageSender.user)
            Container(
              margin: const EdgeInsets.only(left: 16.0),
              child: const CircleAvatar(child: Text('You')),
            ),
        ],
      ),
    );
  }
}
