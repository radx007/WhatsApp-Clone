import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/widgets/loader.dart';
import 'package:whatsclone/features/auth/controller/auth_controller.dart';
import 'package:whatsclone/models/user_model.dart';
import 'package:whatsclone/widgets/chat_list.dart';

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
            StreamBuilder<UserModel>(
              stream: ref.read(authControllerProvider).userDataById(uid).distinct(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Loader(size: 10);
                }
                if ( snapshot.hasData && snapshot.data!.isOnline) {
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
              const Expanded(child: ChatList()),
              TextField(
                decoration: InputDecoration(
                  focusColor: messageColor,
                  filled: true,
                  fillColor: mobileChatBoxColor,
                  hintText: 'Type a message',
                  contentPadding: const EdgeInsets.only(left: 20),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: const BorderSide(
                      width: 0,
                      style: BorderStyle.none,
                    ),
                  ),
                  prefixIcon: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Icon(
                      Icons.emoji_emotions,
                      color: Colors.grey,
                    ),
                  ),
                  suffixIcon: const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.camera, color: Colors.grey),
                        SizedBox(width: 8),
                        Icon(Icons.attach_file, color: Colors.grey),
                        SizedBox(width: 8),
                        Icon(Icons.money, color: Colors.grey),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
