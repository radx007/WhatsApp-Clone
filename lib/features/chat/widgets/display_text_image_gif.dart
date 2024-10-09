import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:whatsclone/common/enums/message_enum.dart';
import 'package:whatsclone/features/chat/widgets/video_player_item.dart';

class DisplayTextImageGif extends StatelessWidget {
  final String message;
  final MessageEnum type;
  const DisplayTextImageGif(
      {super.key, required this.message, required this.type});

  @override
  Widget build(BuildContext context) {
    bool isPlaying = false;
    final AudioPlayer audioPlayer = AudioPlayer();
    return type == MessageEnum.text
        ? Text(
            message,
            style: const TextStyle(
              fontSize: 16,
            ),
          )
        : type == MessageEnum.image
            ? CachedNetworkImage(
                imageUrl: message,
                progressIndicatorBuilder: (context, url, downloadProgress) =>
                    CircularProgressIndicator(value: downloadProgress.progress),
                errorWidget: (context, url, error) => Icon(Icons.error),
              )
            : type == MessageEnum.gif
                ? CachedNetworkImage(
                    imageUrl: message,
                    progressIndicatorBuilder:
                        (context, url, downloadProgress) =>
                            CircularProgressIndicator(
                                value: downloadProgress.progress),
                    errorWidget: (context, url, error) => Icon(Icons.error),
                  )
                : type == MessageEnum.audio
                    ? StatefulBuilder(builder: (context, setState) {
                        return IconButton(
                          constraints: BoxConstraints(
                            minWidth: 100,
                          ),
                          onPressed: () async {
                            if (isPlaying) {
                              await audioPlayer.pause();
                              setState(() {
                                isPlaying = false;
                              });
                            } else {
                              await audioPlayer.play(
                                UrlSource(message),
                              );
                              setState(() {
                                isPlaying = true;
                              });
                            }
                          },
                          icon: Icon(isPlaying?Icons.pause_circle: Icons.play_circle),
                        );
                      })
                    : VideoPlayerItem(message: message);
  }
}
