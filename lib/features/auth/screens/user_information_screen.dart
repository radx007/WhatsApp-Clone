import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/features/auth/controller/auth_controller.dart';

import '../../../common/utils/utils.dart';

class UserInformationScreen extends ConsumerStatefulWidget {
  static const routeName = '/user-information-screen';
  const UserInformationScreen({super.key});

  @override
  ConsumerState<UserInformationScreen> createState() =>
      _UserInformationScreenState();
}

class _UserInformationScreenState extends ConsumerState<UserInformationScreen> {
  final TextEditingController nameController = TextEditingController();
  File? image;

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
  }

  void selectImage() async {
    image = await pickImageFromGallery(context);
    setState(() {});
  }

  void storeUserData() async {
    String name = nameController.text.trim();

    // Define a regex pattern for valid names
    RegExp namePattern = RegExp(r'^[a-zA-Z0-9 ._-]{1,25}$');

    if (name.isEmpty) {
      showSnackBar(
        context: context,
        content: 'Name cannot be empty',
      );
      return;
    } else if (!namePattern.hasMatch(name)) {
      showSnackBar(
        context: context,
        content: 'Invalid name format',
      );
      return;
    }

    ref.read(authControllerProvider).saveUserDataToFireBase(
          name: name,
          profilePic: image,
          context: context,
        );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.black,
                    radius: 64,
                    backgroundImage: image != null
                        ? FileImage(image!)
                        : const NetworkImage(
                            'https://scontent.fczl2-2.fna.fbcdn.net/v/t39.30808-6/461553353_1105944367558248_2630453888469953400_n.jpg?stp=dst-jpg_p526x296&_nc_cat=1&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeGqfN-tdiDWt81jZk7UOyH7j2MAsivl4uiPYwCyK-Xi6F4qMLgtYuzE3bCgeguL-DZ3cnW8QsbcBB9PRiV1G6wJ&_nc_ohc=1H8vtiIVaaIQ7kNvgFeFTyn&_nc_ht=scontent.fczl2-2.fna&_nc_gid=AG85bK8aGl6DrLXSsdu_CWN&oh=00_AYA1W67gNj3MjTQUuwDnAqfA3Q7M2SWt4ypBk3AbYfhf-w&oe=67043E35',
                          ),
                  ),
                  Positioned(
                    bottom: -5,
                    left: 80,
                    child: IconButton(
                      onPressed: selectImage,
                      icon: const Icon(
                        Icons.add_a_photo,
                        color: messageColor,
                      ),
                    ),
                  ),
                ],
              ),
              Row(
                children: [
                  Container(
                    width: size.width * 0.85,
                    padding: const EdgeInsets.all(20),
                    child: TextField(
                      controller: nameController,
                      decoration: const InputDecoration(
                        hintText: 'Enter your name',
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: messageColor,
                          ),
                        ),
                      ),
                      cursorColor: messageColor,
                    ),
                  ),
                  IconButton(
                    onPressed: storeUserData,
                    icon: const Icon(
                      Icons.done,
                      color: messageColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
