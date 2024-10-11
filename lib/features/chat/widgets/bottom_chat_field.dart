import 'dart:io';

import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
// import 'package:enough_giphy_flutter/enough_giphy_flutter.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_sound/flutter_sound.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/enums/message_enum.dart';
import 'package:whatsclone/common/providers/message_reply_provider.dart';
import 'package:whatsclone/common/utils/utils.dart';
import 'package:whatsclone/features/chat/controller/chat_controller.dart';
import 'package:whatsclone/features/chat/widgets/message_reply_preview.dart';

class BottomChatField extends ConsumerStatefulWidget {
  final String recieverUserId;
  const BottomChatField({
    required this.recieverUserId,
    super.key,
  });

  @override
  ConsumerState<BottomChatField> createState() => _BottomChatFieldState();
}

class _BottomChatFieldState extends ConsumerState<BottomChatField> {
  bool isShowSendButton = false;
  final TextEditingController _messageController = TextEditingController();
  FlutterSoundRecorder? _soundRecorder;
  bool isRecorderInit = false;
  bool isRecording = false;
  bool isShowEmojiContainer = false;
  FocusNode focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    // Add a listener to hide the emoji container when the text field is focused
    focusNode.addListener(() {
      if (focusNode.hasFocus) {
        hideEmojiContainer();
      }
    });
    _soundRecorder = FlutterSoundRecorder();
    openAudio();
  }

  void openAudio() async {
    final status = await Permission.microphone.request();
    if (status != PermissionStatus.granted) {
      throw RecordingPermissionException('Mic permission not allowed');
    }
    await _soundRecorder!.openRecorder();
    isRecorderInit = true;
  }

  @override
  void dispose() {
    super.dispose();
    _messageController.dispose();
    focusNode.dispose(); // Clean up the focus node
    _soundRecorder!.closeRecorder();
    isRecorderInit = false;
  }

  void sendTextMessage() async {
    if (isShowSendButton) {
      // Sending the text message logic
      ref.read(chatControllerProvider).sendTextMessage(
            context: context,
            text: _messageController.text.trim(),
            recieverUserId: widget.recieverUserId,
          );

      setState(() {
        _messageController.clear();
        isShowSendButton = false;
      });
    } else {
      var tempDir = await getTemporaryDirectory();
      var path = '${tempDir.path}/flutter_sound.aac';
      if (!isRecorderInit) {
        return;
      }
      if (isRecording) {
        await _soundRecorder!.stopRecorder();
        sendFileMessage(File(path), MessageEnum.audio);
      } else {
        await _soundRecorder!.startRecorder(
          toFile: path,
        );
      }
      setState(() {
        isRecording = !isRecording;
      });
    }
  }

  void sendFileMessage(File file, MessageEnum fileEnum) {
    ref.read(chatControllerProvider).sendFileMessage(
          context: context,
          file: file,
          recieverUserId: widget.recieverUserId,
          messageEnum: fileEnum,
        );
  }

  void sendGIFMessage(String gifUrl) {
    ref.read(chatControllerProvider).sendGIFMessage(
          context: context,
          gifUrl: gifUrl,
          recieverUserId: widget.recieverUserId,
        );
  }

  void selectImage() async {
    File? image = await pickImageFromGallery(context);
    if (image != null) {
      sendFileMessage(image, MessageEnum.image);
    }
  }

  void selectVideo() async {
    File? video = await pickVideoFromGallery(context);
    if (video != null) {
      sendFileMessage(video, MessageEnum.video);
    }
  }

  void selectGIF() async {
    GiphyGif? gif = await pickGIF(context);
    if (gif != null) {
      sendGIFMessage(gif.images!.original!.url);
    }
  }

  void hideEmojiContainer() {
    isShowEmojiContainer = false;
    setState(() {});
  }

  void showEmojiContainer() {
    isShowEmojiContainer = true;
    setState(() {});
  }

  void showKeyboard() => focusNode.requestFocus();
  void hideKeyboard() => focusNode.unfocus();

  void toggleEmojiKeyboardContainer() {
    if (isShowEmojiContainer) {
      showKeyboard(); // Bring up the keyboard if the emoji container is showing
      hideEmojiContainer();
    } else {
      hideKeyboard();
      Future.delayed(const Duration(milliseconds: 100), () {
        showEmojiContainer(); // Show the emoji container after a delay
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final messageReply = ref.watch(messageReplyProvider);
    final isShowMessageReply = messageReply != null;
    return Column(
      children: [
        isShowMessageReply ? const MessageReplyPreview() : SizedBox(),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextField(
                  enabled: true,
                  focusNode: focusNode,
                  controller: _messageController,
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
                    prefixIcon: SizedBox(
                      // width: 100,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            iconSize: 25,
                            onPressed: toggleEmojiKeyboardContainer,
                            icon: const Icon(
                              Icons.emoji_emotions,
                              color: Colors.grey,
                            ),
                          ),
                          IconButton(
                            onPressed: selectGIF,
                            icon: const Icon(
                              Icons.gif,
                              color: Colors.grey,
                              size: 30,
                            ),
                          ),
                        ],
                      ),
                    ),
                    suffixIcon: SizedBox(
                      width: 100,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          IconButton(
                            onPressed: selectImage,
                            icon: const Icon(
                              Icons.camera_alt,
                              color: Colors.grey,
                              size: 25,
                            ),
                          ),
                          IconButton(
                            onPressed: selectVideo,
                            icon: const Icon(
                              Icons.attach_file,
                              color: Colors.grey,
                              size: 25,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  onChanged: (value) {
                    if (value.isNotEmpty && !isShowSendButton) {
                      setState(() {
                        isShowSendButton = true;
                      });
                    } else if (value.isEmpty && isShowSendButton) {
                      setState(() {
                        isShowSendButton = false;
                      });
                    }
                  },
                ),
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 8, right: 2, left: 2, top: 8),
              child: CircleAvatar(
                backgroundColor: const Color(0xFF128C7E),
                child: IconButton(
                  onPressed: sendTextMessage,
                  icon: Icon(
                    isShowSendButton
                        ? Icons.send
                        : isRecording
                            ? Icons.stop_outlined
                            : Icons.mic,
                  ),
                ),
              ),
            ),
          ],
        ),
        if (isShowEmojiContainer)
          SizedBox(
            height: 310,
            child: EmojiPicker(
              onEmojiSelected: (category, emoji) {
                setState(() {
                  _messageController.text =
                      _messageController.text + emoji.emoji;
                  if (_messageController.text.isNotEmpty && !isShowSendButton) {
                    isShowSendButton = true;
                  } else if (_messageController.text.isEmpty &&
                      isShowSendButton) {
                    isShowSendButton = false;
                  }
                });
              },
              onBackspacePressed: () {
                setState(() {
                  // Get the current text
                  final currentText = _messageController.text;
                  // Remove the last character or emoji if the text is not empty
                  if (currentText.isNotEmpty) {
                    _messageController.text =
                        currentText.substring(0, currentText.length - 2);
                  }
                  // Update the send button visibility based on the text content
                  if (_messageController.text.isEmpty) {
                    isShowSendButton = false;
                  } else {
                    isShowSendButton = true;
                  }
                });
              },
              config: Config(
                height: 256,
                emojiViewConfig:
                    EmojiViewConfig(backgroundColor: backgroundColor),
                checkPlatformCompatibility: true,
                viewOrderConfig: const ViewOrderConfig(
                  top: EmojiPickerItem.categoryBar,
                  middle: EmojiPickerItem.emojiView,
                  bottom: EmojiPickerItem.searchBar,
                ),
                skinToneConfig:
                    const SkinToneConfig(indicatorColor: messageColor),
                categoryViewConfig: const CategoryViewConfig(
                    backgroundColor: backgroundColor,
                    iconColor: messageColor,
                    indicatorColor: tabColor,
                    dividerColor: messageColor,
                    iconColorSelected: tabColor),
                bottomActionBarConfig: const BottomActionBarConfig(
                    backgroundColor: messageColor, buttonColor: messageColor),
                searchViewConfig: const SearchViewConfig(
                  backgroundColor: backgroundColor,
                  buttonIconColor: Colors.white,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
