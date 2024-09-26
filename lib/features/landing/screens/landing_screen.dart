import 'package:flutter/material.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/widgets/custom_button.dart';
import 'package:whatsclone/features/auth/screens/login_screen.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({super.key});

  void navigateToLoginScreen(BuildContext ctx) {
    Navigator.pushNamed(ctx, LoginScreen.routeName);
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final keyboardVisible = MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      body: SafeArea(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (!keyboardVisible) // Only show this when the keyboard is not visible
              ...[
              const Text(
                'Welcome to Whatsapp',
                style: TextStyle(
                  fontSize: 33,
                  fontWeight: FontWeight.w600,
                ),
              ),
              SizedBox(
                height: size.height / 9,
              ),
              Image.asset(
                'assets/bg.png',
                height: 340,
                width: 340,
                color: tabColor,
              ),
              SizedBox(
                height: size.height / 9,
              ),
              const Padding(
                padding: EdgeInsets.all(15),
                child: Text(
                  'Read our Privacy Policy. Tap "Agree and continue" to accept the terms of Service.',
                  style: TextStyle(
                    color: greyColor,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: size.width * .75,
                child: CustomButton(
                  text: 'AGREE AND CONTINUE',
                  onPressed: () => navigateToLoginScreen(context),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
