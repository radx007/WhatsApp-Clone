import 'package:flutter/material.dart';
import 'package:whatsclone/common/widgets/error.dart';
import 'package:whatsclone/features/auth/screens/login_screen.dart';
import 'package:whatsclone/features/auth/screens/otp_screen.dart';
import 'package:whatsclone/features/auth/screens/user_information_screen.dart';
import 'package:whatsclone/features/select_contacts/screens/select_contacts_screen.dart';

Route<dynamic> generateRoute(RouteSettings settings) {
  switch (settings.name) {
    case LoginScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const LoginScreen(),
      );
    case OtpScreen.routeName:
      final verifiacationId = settings.arguments as String;
      return MaterialPageRoute(
        builder: (ctx) => OtpScreen(
          verificationId: verifiacationId,
        ),
      );
    case UserInformationScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const UserInformationScreen(),
      );
    case SelectContactsScreen.routeName:
      return MaterialPageRoute(
        builder: (ctx) => const SelectContactsScreen(),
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
