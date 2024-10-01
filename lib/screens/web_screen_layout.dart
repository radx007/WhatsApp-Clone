import 'package:flutter/material.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/features/chat/widgets/chat_list.dart';
import 'package:whatsclone/widgets/contacts_list.dart';
import 'package:whatsclone/widgets/web_chat_appbar.dart';
import 'package:whatsclone/widgets/web_profile_bar.dart';
import 'package:whatsclone/widgets/web_search_bar.dart';

class WebScreenLayout extends StatelessWidget {
  const WebScreenLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Flexible(
            child: Column(children: [
              WebProfileBar(),
              WebSearchBar(),
              Expanded(
                child: ContactsList(),
              ),
            ]),
          ),
          Container(
            width: MediaQuery.of(context).size.width * .75,
            decoration: const BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage('assets/backgroundImage.png'),
              ),
            ),
            child: Column(
              children: [
                const WebChatAppbar(),
                const Expanded(child: ChatList()),
                // Message Input Box
                Container(
                  height: MediaQuery.of(context).size.height * 0.07,
                  constraints: const BoxConstraints(
                    minHeight: 60,
                  ),
                  padding: const EdgeInsets.all(10),
                  decoration: const BoxDecoration(
                    border: Border(
                      bottom: BorderSide(color: dividerColor),
                    ),
                    color: chatBarMessage,
                  ),
                  child: Row(
                    children: [
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.emoji_emotions_outlined,
                          color: Colors.grey,
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.attach_file,
                          color: Colors.grey,
                        ),
                      ),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 10,
                            right: 15,
                          ),
                          child: TextField(
                            decoration: InputDecoration(
                              filled: true,
                              fillColor: searchBarColor,
                              hintText: 'Type a message',
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(20),
                                borderSide: const BorderSide(
                                  width: 0,
                                  style: BorderStyle.none,
                                ),
                              ),
                              contentPadding: const EdgeInsets.only(
                                left: 20,
                              ),
                            ),
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: () {},
                        icon: const Icon(
                          Icons.mic,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
