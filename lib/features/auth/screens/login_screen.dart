import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl_phone_field/countries.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:intl_phone_field/phone_number.dart';
import 'package:whatsclone/colors.dart';
import 'package:whatsclone/common/utils/utils.dart';
import 'package:whatsclone/common/widgets/custom_button.dart';
import 'package:whatsclone/features/auth/controller/auth_controller.dart';

class LoginScreen extends ConsumerStatefulWidget {
  static const routeName = '/login-screen';
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _phoneController = TextEditingController();
  String _completePhoneNumber = '';
  bool _isValidPhoneNumber = false;

  get completeNumber => null;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void sendPhoneNumber() {
    if (_isValidPhoneNumber && _completePhoneNumber.isNotEmpty) {
      ref.read(authControllerProvider).signInWithPhone(
            context,
            _completePhoneNumber.trim(),
          );
    } else {
      showSnackBar(context: context, content: 'Fill out all the fields');
    }
  }

  static Country getCountry(String phoneNumber) {
    if (phoneNumber == "") {
      throw NumberTooShortException();
    }

    final validPhoneNumber = RegExp(r'^[+0-9]*[0-9]*$');

    if (!validPhoneNumber.hasMatch(phoneNumber)) {
      throw InvalidCharactersException();
    }

    if (phoneNumber.startsWith('+')) {
      return countries.firstWhere((country) => phoneNumber
          .substring(1)
          .startsWith(country.dialCode + country.regionCode));
    }
    return countries.firstWhere((country) =>
        phoneNumber.startsWith(country.dialCode + country.regionCode));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Enter your phone number'),
        backgroundColor: backgroundColor,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 50),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                children: [
                  SizedBox(
                    height: size.height * .20,
                  ),
                  const Text(
                    'WhatsApp will need to verify your phone number',
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: IntlPhoneField(
                        controller: _phoneController,
                        decoration: const InputDecoration(
                          labelText: 'phone number',
                          border: OutlineInputBorder(
                            borderSide: BorderSide(),
                          ),
                        ),
                        initialCountryCode: 'DZ',
                        onChanged: (phone) {
                          _completePhoneNumber = phone.completeNumber;

                          // Call the static method to get the country based on the complete phone number
                          Country country = getCountry(phone.completeNumber);

                          // Check the length of the complete phone number
                          if (_phoneController.text.trim().length <
                              country.maxLength) {
                            setState(() {
                              _isValidPhoneNumber = false;
                            }); // Handle short numbers
                          } else {
                            setState(() {
                              _isValidPhoneNumber = true;
                            });
                          }
                        }),
                  ),
                ],
              ),
            ),
            SizedBox(
              width: size.width * .30,
              child: CustomButton(
                text: 'Next',
                onPressed: _isValidPhoneNumber ? sendPhoneNumber : null,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
