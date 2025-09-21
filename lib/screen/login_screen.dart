import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:nart_assignment_18_09_2025/model/messages.dart';
import 'package:nart_assignment_18_09_2025/model/post_items.dart';
import 'package:nart_assignment_18_09_2025/model/profile_information.dart';
import 'package:nart_assignment_18_09_2025/screen/profile_screen.dart';
import 'package:nart_assignment_18_09_2025/screen/registration_screen.dart';

import '../model/friends_list.dart';
import 'main_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  @override
  Widget build(BuildContext context) {
    double mediaQueryWidth = MediaQuery.of(context).size.width;
    double mediaQueryHeight = MediaQuery.of(context).size.height;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: mediaQueryHeight * 0.1),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [Image.asset("assets/images/InstagramLogoBig.png")],
            ),
            SizedBox(height: mediaQueryHeight * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: mediaQueryHeight * 0.1,
                  width: mediaQueryWidth * 0.95,
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: "usernameLoc".tr(),
                      hintStyle: TextStyle(
                        color: Color.fromRGBO(153, 153, 153, 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromRGBO(153, 153, 153, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: mediaQueryHeight * 0.1,
                  width: mediaQueryWidth * 0.95,
                  child: TextField(
                    obscureText: true,
                    decoration: InputDecoration(
                      hintText: "passwordLoc".tr(),
                      hintStyle: TextStyle(
                        color: Color.fromRGBO(153, 153, 153, 1),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Color.fromRGBO(153, 153, 153, 1),
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(5.0),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: mediaQueryHeight * 0.075,
                  width: mediaQueryWidth * 0.95,
                  child: Text(
                    "forgotPasswordLoc".tr(),
                    textAlign: TextAlign.end,
                    style: TextStyle(color: Colors.blueAccent),
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blueAccent,
                  ),
                  alignment: Alignment.center,
                  height: mediaQueryHeight * 0.07,
                  width: mediaQueryWidth * 0.95,
                  child: InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => MainScreen()),
                      );
                    },
                    child: Text(
                      "logInLoc".tr(),
                      style: TextStyle(
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: mediaQueryHeight * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset("assets/images/FacebookIcon.png"),
                SizedBox(width: mediaQueryWidth * 0.02),
                SizedBox(
                  child: Text(
                    "logInWithFacebookLoc".tr(),
                    style: TextStyle(
                      fontWeight: FontWeight.w500,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: mediaQueryHeight * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  height: 1,
                  width: mediaQueryWidth * 0.37,
                  color: Color.fromRGBO(229, 229, 229, 1),
                ),
                Text(
                  "orLoc".tr(),
                  style: TextStyle(color: Color.fromRGBO(153, 153, 153, 1)),
                ),
                Container(
                  height: 1,
                  width: mediaQueryWidth * 0.37,
                  color: Color.fromRGBO(229, 229, 229, 1),
                ),
              ],
            ),
            SizedBox(height: mediaQueryHeight * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  "dontHaveAnAccountLoc".tr(),
                  style: TextStyle(color: Color.fromRGBO(153, 153, 153, 1)),
                ),
                InkWell(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (context) => RegistrationScreen(),
                      ),
                    );
                  },
                  child: Text(
                    "signUpLoc".tr(),
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
            SizedBox(height: mediaQueryHeight * 0.05),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                InkWell(
                  onTap: () {
                    if (context.locale == Locale('ar')) {
                      context.setLocale(Locale('en'));
                    } else if (context.locale == Locale('en')) {
                      context.setLocale(Locale('ar'));
                    }
                  },
                  child: Text(
                    "languageLoc".tr(),
                    style: TextStyle(color: Colors.blue),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
