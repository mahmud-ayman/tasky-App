import 'dart:developer';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taskyy/Screens/Login_screen.dart';
import 'package:taskyy/firebase/firebase_auth_helper.dart';
import 'package:taskyy/models/user_model.dart';
import 'package:taskyy/wedgits/TextFormFieldHelper.dart';
import 'package:taskyy/wedgits/registerText.dart';

class Registerscreen extends StatelessWidget {
  var formkey = GlobalKey<FormState>();
  var username = TextEditingController();
  var email = TextEditingController();
  var password = TextEditingController();
  var confirm = TextEditingController();
  Registerscreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Form(
            key: formkey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 20),
                      child: Text(
                        "Register",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontWeight: FontWeight.w700,
                          fontSize: 35,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.05,
                      ),
                      child: Text(
                        "Username",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),

                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextFormFieldHelper(
                    onValidate: (text) {
                      if (text == null || text.isEmpty)
                        return "Username is required";
                      return null;
                    },
                    controller: username,
                    hint: "enter username...",
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.05,
                      ),
                      child: Text(
                        "Email",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextFormFieldHelper(
                    controller: email,
                    hint: "Enter ur email",
                    borderRadius: BorderRadius.circular(10),
                    onValidate: (text) {
                      if (text == null || text.isEmpty) {
                        return "Email is required";
                      }

                      String pattern = r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$';
                      RegExp regex = RegExp(pattern);

                      if (!regex.hasMatch(text)) {
                        return "Please enter a valid email";
                      }

                      return null;
                    },
                  ),
                ),

                SizedBox(height: MediaQuery.of(context).size.height * 0.02),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.05,
                      ),
                      child: Text(
                        "Password",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormFieldHelper(
                    onValidate: (text) {
                      if (text == null || text.isEmpty)
                        return "Password is required";
                      if (text.length < 6)
                        return "Password must be at least 6 characters";
                      return null;
                    },
                    controller: password,
                    borderRadius: BorderRadius.circular(10),
                    hint: "password",
                    isPassword: true,
                  ),
                ),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.05,
                      ),
                      child: Text(
                        "Confirm Password ",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: MediaQuery.of(context).size.width * 0.05,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormFieldHelper(
                    onValidate: (text) {
                      if (text != password.text)
                        return "Passwords do not match";
                      return null;
                    },
                    controller: confirm,
                    borderRadius: BorderRadius.circular(10),
                    hint: "Your Password",
                    isPassword: true,
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),

                MaterialButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await register(email.text, password.text, context);
                    }
                  },

                  color: const Color(0xFF5F33E1),
                  minWidth: MediaQuery.of(context).size.width * 0.9,
                  height: 52,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "Register",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                registerTextWidget(
                  text: 'Already have an account?  ',
                  bottomText: 'Login',
                  route: LoginScreen(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Future<void> register(
    String email,
    String password,
    BuildContext context,
  ) async {
    try {
      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      FirebaseAuthHelper.addUser(UserModel(email: email, name: username.text));
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => LoginScreen()),
      );
    } on FirebaseAuthException catch (e) {
      String message = '';
      if (e.code == 'weak-password') {
        message = 'The password provided is too weak.';
      } else if (e.code == 'email-already-in-use') {
        message = 'The account already exists for that email.';
      } else {
        message = e.message ?? 'An error occurred';
      }

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(message)));
    } catch (e) {
      log(e.toString());
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('An unexpected error occurred')));
    }
  }
}
