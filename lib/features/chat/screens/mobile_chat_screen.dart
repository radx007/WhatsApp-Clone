import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/common/widgets/loader.dart';
import 'package:whatsclone/features/auth/controller/auth_controller.dart';
import 'package:whatsclone/features/chat/widgets/bottom_chat_field.dart';
import 'package:whatsclone/features/chat/widgets/chat_list.dart';

class MobileChatScreen extends ConsumerWidget {
  static const routeName = '/mobile-chat-screeen';

  final String name;
  final String uid;
  const MobileChatScreen({
    super.key,
    required this.name,
    required this.uid,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Row(
          children: [
            ref.watch(chatStatusProvider(uid)).when(
                  data: (data) {
                    if (data!.isOnline) {
                      return const Icon(
                        Icons.circle,
                        color: Colors.green,
                        size: 15,
                      );
                    } else {
                      return const Icon(
                        Icons.circle,
                        color: Colors.grey,
                        size: 15,
                      );
                    }
                  },
                  error: (err, trace) {
                    return ErrorScreen(
                      error: err.toString(),
                    );
                  },
                  loading: () => const Loader(
                    size: 10,
                  ),
                ),
            const SizedBox(width: 5),
            Text(name),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.video_call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.more_vert),
          ),
        ],
      ),
      body: SafeArea(
        child: GestureDetector(
          onTap: () {
            // Unfocus the text field when tapping outside
            FocusScope.of(context).unfocus();
          },
          child: Column(
            children: [
              Expanded(
                child: ChatList(
                  contactId: uid,
                ),
              ),
              BottomChatField(
                recieverUserId: uid,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
