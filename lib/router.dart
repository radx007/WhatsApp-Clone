import 'package:flutter/material.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/features/auth/screens/login_screen.dart';
import 'package:whatsclone/features/auth/screens/otp_screen.dart';
import 'package:whatsclone/features/auth/screens/user_information_screen.dart';
import 'package:whatsclone/features/select_contacts/screens/select_contacts_screen.dart';
import 'package:whatsclone/features/chat/screens/mobile_chat_screen.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    // LOGIN Screen
    case LoginScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const LoginScreen(),
      );

    // OTP Screen
    case OtpScreen.routeName:
      final verifiacationId = settings.arguments as String;
      return MaterialPageRoute(
        builder: (ctx) => OtpScreen(
          verificationId: verifiacationId,
        ),
      );

    // USER INFORMATION Screen
    case UserInformationScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const UserInformationScreen(),
      );

    // SELECT CONTACT Screen
    case SelectContactsScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const SelectContactsScreen(),
      );

    // MOBILE CHAT Screen
    case MobileChatScreen.routeName:
      final arguments = settings.arguments as Map<String, dynamic>;
      final name = arguments['name'];
      final uid = arguments['uid'];
      return MaterialPageRoute(
        builder: (ctx) => MobileChatScreen(
          name: name,
          uid: uid,
        ),
      );

    default:
      return MaterialPageRoute(
        builder: (ctx) => const Scaffold(
          body: ErrorScreen(
            error: 'This page doesn\'t exist',
          ),
        ),
      );
  }
}
