import 'package:flutter/material.dart';
import 'package:whatsclone/info.dart';
import 'package:whatsclone/widgets/my_message_card.dart';
import 'package:whatsclone/widgets/sender_message_card.dart';

class ChatList extends StatefulWidget {
  const ChatList({super.key});

  @override
  State<ChatList> createState() => _ChatListState();
}

class _ChatListState extends State<ChatList> {
   final ScrollController _scrollController = ScrollController();
    @override
  void initState() {
    super.initState();
    // Ensure the list is scrolled to the bottom when the screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _scrollToBottom();
    });
  }

  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.maxScrollExtent,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }
  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      
      controller: _scrollController,
      itemBuilder: (ctx, index) {
        if (messages[index]['isMe'] == true) {
          return MyMessageCard(
            message: messages[index]['text'].toString(),
            date: messages[index]['time'].toString(),
          );
        }
        
        return SenderMessageCard(
          message: messages[index]['text'].toString(),
          date: messages[index]['time'].toString(),
        );
      },
      itemCount: messages.length,
    );
  }
}
