import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/common/widgets/loader.dart';

import 'package:whatsclone/features/chat/controller/chat_controller.dart';

import 'package:whatsclone/widgets/my_message_card.dart';
import 'package:whatsclone/widgets/sender_message_card.dart';

class ChatList extends ConsumerStatefulWidget {
  final String contactId;
  const ChatList({
    required this.contactId,
    super.key,
  });

  @override
  ConsumerState<ChatList> createState() => _ChatListState();
}

class _ChatListState extends ConsumerState<ChatList> {
  final ScrollController _scrollController = ScrollController();
  // @override
  // void initState() {
  //   super.initState();
  //   // Ensure the list is scrolled to the bottom when the screen loads
  //   WidgetsBinding.instance.addPostFrameCallback((_) {
  //     _scrollToBottom();
  //   });
  // }

  void _scrollToBottom() {
    _scrollController.animateTo(
      _scrollController.position.extentTotal,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final chatMessages = ref.watch(chatMessagesProvider(widget.contactId));
    return chatMessages.when(
      data: (data) {
        SchedulerBinding.instance.addPostFrameCallback((_) {
          _scrollToBottom();
        });
        return ListView.builder(
          controller: _scrollController,
          itemCount: data.length,
          itemBuilder: (ctx, index) {
            var message = data[index];
            var timeSent = DateFormat.Hm().format(message.timeSent);
            if (message.senderId == FirebaseAuth.instance.currentUser!.uid) {
              return MyMessageCard(
                message: message.text,
                date: timeSent,
              );
            }

            return SenderMessageCard(
              message: message.text,
              date: timeSent,
            );
          },
        );
      },
      error: (err, trace) {
        return ErrorScreen(
          error: err.toString(),
        );
      },
      loading: () => const Loader(
        size: 50,
      ),
    );
  }
}
