import 'package:flutter/material.dart';
import 'package:whatsclone/colors.dart';

class Loader extends StatelessWidget {
  const Loader({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(
        backgroundColor: backgroundColor,
        color: messageColor,
      ),
    );
  }
}
