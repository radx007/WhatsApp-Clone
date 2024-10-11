// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/common/enums/message_enum.dart';

class MessageReply {
  final String message;
  final bool isMe;
  final MessageEnum messageEnum;
  MessageReply({
    required this.message,
    required this.isMe,
    required this.messageEnum,
  });
}


// Notifier class that handles the reply state
class MessageReplyNotifier extends Notifier<MessageReply?> {
  @override
  MessageReply? build() {
    return null; // Initially, there's no reply
  }

  // Method to set a new reply message
  void setReply(MessageReply messageReply) {
    state = messageReply; // Update the state with a new message reply
  }

  // Method to clear the reply
  void clearReply() {
    state = null; // Clear the reply by setting state to null
  }
}

// Create a NotifierProvider for MessageReplyNotifier
final messageReplyProvider =
    NotifierProvider<MessageReplyNotifier, MessageReply?>(MessageReplyNotifier.new);