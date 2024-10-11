import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:whatsclone/common/enums/message_enum.dart';
import 'package:whatsclone/common/providers/message_reply_provider.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/common/widgets/loader.dart';

import 'package:whatsclone/features/chat/controller/chat_controller.dart';
import 'package:whatsclone/features/chat/widgets/my_message_card.dart';
import 'package:whatsclone/features/chat/widgets/sender_message_card.dart';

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

  void _scrollToBottom({bool force = false}) {
    if (_scrollController.hasClients) {
      if (force) {
        _scrollController.jumpTo(_scrollController.position.maxScrollExtent);
      } else {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    }
  }

  @override
  void dispose() {
    super.dispose();
    _scrollController.dispose();
  }

  void onMessageSwipe({
    required String message,
    required bool isMe,
    required MessageEnum messageEnum,
  }) {
    ref.read(messageReplyProvider.notifier).setReply(
          MessageReply(
            message: message,
            isMe: isMe,
            messageEnum: messageEnum,
          ),
        );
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
            if (!message.isSeen &&
                message.recieverId == FirebaseAuth.instance.currentUser!.uid) {
              ref.read(chatControllerProvider).setChatMessageSeen(
                    context: context,
                    recieverUserId: widget.contactId,
                    messageId: message.messageId,
                  );
            }
            if (message.senderId == FirebaseAuth.instance.currentUser!.uid) {
              return MyMessageCard(
                type: message.type,
                message: message.text,
                date: timeSent,
                repliedText: message.repliedMessage,
                userName: message.repliedTo,
                repliedMessageType: message.repliedMessageType,
                onLeftSwipe: (details) => onMessageSwipe(
                  message: message.text,
                  isMe: true,
                  messageEnum: message.type,
                ),
                isSeen: message.isSeen,
              );
            }

            return SenderMessageCard(
              message: message.text,
              date: timeSent,
              type: message.type,
              repliedMessageType: message.repliedMessageType,
              repliedText: message.repliedMessage,
              userName: message.repliedTo,
              onRightSwipe: (details) => onMessageSwipe(
                message: message.text,
                isMe: false,
                messageEnum: message.type,
              ),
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
