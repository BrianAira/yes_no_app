import 'package:flutter/material.dart';
import 'package:flutter_application_1/domain/entities/message.dart';
import 'package:flutter_application_1/presentation/widgets/chat/her_message_bubble.dart';
import 'package:flutter_application_1/presentation/widgets/chat/my_message_bubble.dart';
import 'package:flutter_application_1/presentation/widgets/shared/message_field_box.dart';
import 'package:provider/provider.dart';
import 'package:flutter_application_1/presentation/providers/chat_provider.dart';

class ChatScreen extends StatelessWidget {
  const ChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Padding(
          padding: EdgeInsets.all(4.0),
          child: CircleAvatar(
            backgroundImage: NetworkImage(
              'https://loqueva.com/wp-content/uploads/2025/05/cazzu.png',
            ),
          ),
        ),
        title: Text('Aroba'),
        centerTitle: false,
      ),
      body: _ChatView(),
    );
  }
}

class _ChatView extends StatelessWidget {
  //const _ChatView({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatProvider chatProvider= context.watch<ChatProvider>();

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                controller: chatProvider.chatScrollController,
                itemCount: chatProvider.messageList.length,
                itemBuilder: (context, index) {
                  final message = chatProvider.messageList[index];
                  return (message.fromWho == FromWho.me
                      ? MyMessageBubble(myMessage: message,)
                      : HerMessageBubble(message: message,));
                },
              ),
            ),

            MessageFieldBox(
              onValue: chatProvider.sendMessage,
              //onValue: (value) => chatProvider.sendMessage(value)
              ),
            
          ],
        ),
      ),
    );
  }
}
