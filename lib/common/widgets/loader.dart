import 'package:flutter/material.dart';
import 'package:whatsclone/colors.dart';

class Loader extends StatelessWidget {
  final double size;

  const Loader({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    print('Loadinggggggg');
    return Center(
      child: SizedBox(
        width: size, // Change this value to your desired width
        height: size, // Change this value to your desired height (optional)
        child: const CircularProgressIndicator(
          backgroundColor: backgroundColor,
          color: messageColor,
        ),
      ),
    );
  }
}
