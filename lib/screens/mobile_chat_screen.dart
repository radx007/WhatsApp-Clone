import 'package:flutter/material.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/info.dart';
import 'package:whatsclone/widgets/chat_list.dart';

class MobileChatScreen extends StatelessWidget {
  const MobileChatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: appBarColor,
        title: Text(
          info[0]['name'].toString(),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.video_call,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.call,
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.more_vert,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          const Expanded(
            child: ChatList(),
          ),
          // Container(
          //   height: MediaQuery.of(context).size.height * 0.07,
          //   constraints: const BoxConstraints(
          //     minHeight: 60,
          //   ),
          //   padding: const EdgeInsets.all(10),
          //   decoration: const BoxDecoration(
          //     border: Border(
          //       bottom: BorderSide(color: dividerColor),
          //     ),
          //     color: chatBarMessage,
          //   ),
          //   child: Row(
          //     children: [
          //       IconButton(
          //         onPressed: () {},
          //         icon: const Icon(
          //           Icons.emoji_emotions_outlined,
          //           color: Colors.grey,
          //         ),
          //       ),
          //       IconButton(
          //         onPressed: () {},
          //         icon: const Icon(
          //           Icons.attach_file,
          //           color: Colors.grey,
          //         ),
          //       ),
          //       Expanded(
          //         child: Padding(
          //           padding: const EdgeInsets.only(
          //             left: 10,
          //             right: 15,
          //           ),
          //           child: TextField(
          //             decoration: InputDecoration(
          //               filled: true,
          //               fillColor: searchBarColor,
          //               hintText: 'Type a message',
          //               border: OutlineInputBorder(
          //                 borderRadius: BorderRadius.circular(20),
          //                 borderSide: const BorderSide(
          //                   width: 0,
          //                   style: BorderStyle.none,
          //                 ),
          //               ),
          //               contentPadding: const EdgeInsets.only(
          //                 left: 20,
          //               ),
          //             ),
          //           ),
          //         ),
          //       ),
          //       IconButton(
          //         onPressed: () {},
          //         icon: const Icon(
          //           Icons.mic,
          //           color: Colors.grey,
          //         ),
          //       ),IconButton(
          //         onPressed: () {},
          //         icon: const Icon(
          //           Icons.send,
          //           color: Colors.grey,
          //         ),
          //       ),
          //     ],
          //   ),
          // ),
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
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                child: Icon(
                  Icons.emoji_emotions,
                  color: Colors.grey,
                ),
              ),
              suffixIcon: const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisSize: MainAxisSize
                      .min, // Constrain the Row to fit in suffixIcon
                  children: [
                    Icon(
                      Icons.camera,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8), // Add spacing between icons
                    Icon(
                      Icons.attach_file,
                      color: Colors.grey,
                    ),
                    SizedBox(width: 8), // Add spacing between icons
                    Icon(
                      Icons.money,
                      color: Colors.grey,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
