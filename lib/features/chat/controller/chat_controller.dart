// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/common/enums/message_enum.dart';
import 'package:whatsclone/common/providers/message_reply_provider.dart';
import 'package:whatsclone/features/auth/controller/auth_controller.dart';
import 'package:whatsclone/features/chat/repository/chat_repository.dart';
import 'package:whatsclone/models/chat_contact.dart';
import 'package:whatsclone/models/message.dart';

final chatMessagesProvider =
    StreamProvider.family<List<Message>, String>((ref, contactId) {
  return ref
      .watch(chatControllerProvider)
      .getChatMessages(contactId: contactId);
});

final getChatContactProvider = StreamProvider<List<ChatContact>>((ref) {
  return ref.watch(chatControllerProvider).chatContacts();
});

final chatControllerProvider = Provider<ChatController>((ref) {
  final ChatRepository chatRepository = ref.read(chatRepositoryProvider);
  return ChatController(
    chatRepository: chatRepository,
    ref: ref,
  );
});

class ChatController {
  final ChatRepository chatRepository;
  final ProviderRef ref;
  ChatController({
    required this.chatRepository,
    required this.ref,
  });

  Stream<List<Message>> getChatMessages({required String contactId}) {
    return chatRepository.getChatMessages(contactId: contactId);
  }

  Stream<List<ChatContact>> chatContacts() {
    return chatRepository.getChatContacts();
  }

  void sendTextMessage({
    required BuildContext context,
    required String text,
    required String recieverUserId,
  }) {
    final messageReply = ref.read(messageReplyProvider);
    ref.read(userDataAuthProvider).whenData(
          (data) => chatRepository.sendTextMessage(
            context: context,
            text: text,
            recieverUserId: recieverUserId,
            senderUser: data!,
            messageReply: messageReply,
          ),
        );
  }

  void sendFileMessage({
    required BuildContext context,
    required File file,
    required String recieverUserId,
    required MessageEnum messageEnum,
  }) {
    final messageReply = ref.read(messageReplyProvider);
    ref.read(userDataAuthProvider).whenData(
          (userData) => chatRepository.sendFileMessage(
            context: context,
            file: file,
            recieverUserId: recieverUserId,
            senderUserData: userData!,
            ref: ref,
            messageEnum: messageEnum,
            messageReply: messageReply,
          ),
        );

    ref.read(messageReplyProvider.notifier).clearReply();
  }

  void sendGIFMessage({
    required BuildContext context,
    required String gifUrl,
    required String recieverUserId,
  }) {
    final messageReply = ref.read(messageReplyProvider);
    ref.read(userDataAuthProvider).whenData(
          (value) => chatRepository.sendGIFMessage(
              context: context,
              gifUrl: gifUrl,
              recieverUserId: recieverUserId,
              senderUser: value!,
              messageReply: messageReply),
        );
  }

  void setChatMessageSeen({
    required BuildContext context,
    required String recieverUserId,
    required String messageId,
  }) {
    chatRepository.setChatMessageSeen(
      context: context,
      recieverUserId: recieverUserId,
      messageId: messageId,
    );
  }
}
