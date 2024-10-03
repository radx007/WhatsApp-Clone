import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/common/widgets/loader.dart';
import 'package:whatsclone/features/chat/controller/chat_controller.dart';

import 'package:whatsclone/features/chat/screens/mobile_chat_screen.dart';


class ContactsList extends ConsumerWidget {
  const ContactsList({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final chatContacts = ref.watch(getChatContactProvider);
    return Padding(
      padding: const EdgeInsets.only(top: 10),
      child: chatContacts.when(
        data: (data) {
          return ListView.builder(
            shrinkWrap: true,
            itemCount: data.length,
            itemBuilder: (ctx, index) {
              var chatContactData = data[index];
              return Column(
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pushNamed(context, MobileChatScreen.routeName,
                          arguments: {
                            'name': chatContactData.name,
                            'uid': chatContactData.contactId,
                          });
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: ListTile(
                        leading: CircleAvatar(
                          radius: 25,
                          backgroundImage: NetworkImage(
                            chatContactData.profilePic,
                          ),
                        ),
                        title: Text(
                          chatContactData.name,
                          style: const TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(
                            top: 6,
                          ),
                          child: Text(
                            chatContactData.lastMessage,
                            style: const TextStyle(fontSize: 15),
                          ),
                        ),
                        trailing: Text(
                          DateFormat.Hm().format(chatContactData.timeSent),
                          style:
                              const TextStyle(fontSize: 13, color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  const Divider(
                    height: 0,
                    color:
                        dividerColor, // Change the color of the line if needed
                    indent: 85, // Add padding on the left
                  ),
                ],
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
      ),
    );
  }
}
