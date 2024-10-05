// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:whatsclone/common/repositories/common_firebase_storage_repository.dart';
import 'package:whatsclone/common/utils/utils.dart';
import 'package:whatsclone/features/auth/screens/otp_screen.dart';
import 'package:whatsclone/features/auth/screens/user_information_screen.dart';
import 'package:whatsclone/models/user_model.dart';
import 'package:whatsclone/screens/mobile_layout_screen.dart';

final authRepositoryProvider = Provider(
  (ref) => AuthRepository(
    auth: FirebaseAuth.instance,
    firestore: FirebaseFirestore.instance,
  ),
);

class AuthRepository {
  final FirebaseAuth auth;
  final FirebaseFirestore firestore;

  AuthRepository({
    required this.auth,
    required this.firestore,
  });

  Future<UserModel?> getCurrentUserData() async {
    try {
      var userData =
          await firestore.collection('users').doc(auth.currentUser?.uid).get();
      UserModel? user;
      if (userData.data() != null) {
        user = UserModel.fromMap(userData.data()!);
      }

      return user;
    } catch (e) {
      throw ();
    }
  }

  void signInWithPhone(BuildContext context, String phoneNumber) async {
    // print(phoneNumber);
    try {
      await auth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          await auth.signInWithCredential(credential);
        },
        verificationFailed: (e) {
          throw Exception(e.message);
        },
        codeSent: (String verificationId, int? resendToken) async {
          Navigator.pushNamed(
            context,
            OtpScreen.routeName,
            arguments: verificationId,
          );
        },
        codeAutoRetrievalTimeout: (String verificationId) {},
      );
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        // Check mounted before showing a SnackBar
        showSnackBar(
          context: context,
          content: e.message!,
        );
      }
    }
  }

  void verifyOTP({
    required BuildContext context,
    required String verificationId,
    required String userOTP,
  }) async {
    try {
      PhoneAuthCredential credential = PhoneAuthProvider.credential(
        verificationId: verificationId,
        smsCode: userOTP,
      );
      await auth.signInWithCredential(credential);
      if (context.mounted) {
        Navigator.pushNamedAndRemoveUntil(
          context,
          UserInformationScreen.routeName,
          (route) => false,
        );
      }
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        // Check mounted before showing a SnackBar
        showSnackBar(
          context: context,
          content: e.message!,
        );
      }
    }
  }

  void saveUserDataToFireBase(
      {required String name,
      required File? profilePic,
      required ProviderRef ref,
      required BuildContext context}) async {
    try {
      String uid = auth.currentUser!.uid;
      String photoUrl =
          'https://scontent.fczl2-2.fna.fbcdn.net/v/t39.30808-6/461553353_1105944367558248_2630453888469953400_n.jpg?stp=dst-jpg_p526x296&_nc_cat=1&ccb=1-7&_nc_sid=833d8c&_nc_eui2=AeGqfN-tdiDWt81jZk7UOyH7j2MAsivl4uiPYwCyK-Xi6F4qMLgtYuzE3bCgeguL-DZ3cnW8QsbcBB9PRiV1G6wJ&_nc_ohc=1H8vtiIVaaIQ7kNvgFeFTyn&_nc_ht=scontent.fczl2-2.fna&_nc_gid=AG85bK8aGl6DrLXSsdu_CWN&oh=00_AYA1W67gNj3MjTQUuwDnAqfA3Q7M2SWt4ypBk3AbYfhf-w&oe=67043E35';

      if (profilePic != null) {
        photoUrl = await ref
            .read(commonFirebaseStorageRepositoryProvider)
            .storeFileToFirebase('profilePic/$uid', profilePic);
      }
      var user = UserModel(
        name: name,
        uid: uid,
        profilePic: photoUrl,
        phoneNumber: auth.currentUser!.phoneNumber!,
        isOnline: true,
        groupId: [],
      );

      await firestore.collection('users').doc(uid).set(user.toMap());
      if (context.mounted) {
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (ctx) => const MobileLayoutScreen()),
          (routr) => false,
        );
      }
    } catch (e) {
      if (context.mounted) {
        // Check mounted before showing a SnackBar
        showSnackBar(
          context: context,
          content: e.toString(),
        );
      }
    }
  }

  Stream<UserModel> userData(String userId) {
    return firestore.collection('users').doc(userId).snapshots().map(
          (event) => UserModel.fromMap(
            event.data()!,
          ),
        );
  }

  void setUserState(bool isOnline) async {
    await firestore
        .collection('users')
        .doc(auth.currentUser!.uid)
        .update({'isOnline': isOnline});
  }
}
