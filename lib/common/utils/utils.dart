import 'dart:io';


import 'package:flutter/material.dart';
import 'package:giphy_get/giphy_get.dart';
import 'package:image_picker/image_picker.dart';

void showSnackBar({required BuildContext context, required String content}) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(
        content,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: Colors.red,
      showCloseIcon: true,
    ),
  );
}

Future<File?> pickImageFromGallery(BuildContext context) async {
  File? image;

  try {
    final ImagePicker imagePicker = ImagePicker();
    final pickedImage = await imagePicker.pickImage(source: ImageSource.camera);
    if (pickedImage != null) {
      image = File(pickedImage.path);
    }
  } catch (e) {
    if (context.mounted) {
      showSnackBar(
        context: context,
        content: e.toString(),
      );
    }
  }
  return image;
}

Future<File?> pickVideoFromGallery(BuildContext context) async {
  File? video;

  try {
    final ImagePicker videoPicker = ImagePicker();
    final pickedvideo = await videoPicker.pickVideo(source: ImageSource.camera);
    if (pickedvideo != null) {
      video = File(pickedvideo.path);
    }
  } catch (e) {
    if (context.mounted) {
      showSnackBar(
        context: context,
        content: e.toString(),
      );
    }
  }
  return video;
}

Future<GiphyGif?> pickGIF(BuildContext context) async {
  GiphyGif? gif;
  try {
    gif = await GiphyGet.getGif(
      context: context,
      apiKey: 'PxeBSUZafwlBV6FpEy8TjrgDmU9ks91x',
      lang: GiphyLanguage.english,
    );
  } catch (e) {
    if (context.mounted) {
      showSnackBar(
        context: context,
        content: e.toString(),
      );
    }
  }
  return gif;
}
