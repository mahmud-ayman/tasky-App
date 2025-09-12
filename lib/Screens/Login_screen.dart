import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:taskyy/Screens/RegisterScreen.dart';
import 'package:taskyy/Screens/home_screen.dart';
import 'package:taskyy/wedgits/TextFormFieldHelper.dart';
import 'package:taskyy/wedgits/registerText.dart';

class LoginScreen extends StatelessWidget {
  LoginScreen({super.key});
  static const String routename = "login";

  var formkey = GlobalKey<FormState>();
  var email = TextEditingController();

  var password = TextEditingController();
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
                        "Login",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontWeight: FontWeight.w700,
                          fontSize: 35,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.08),

                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.04,
                      ),
                      child: Text(
                        "Email",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: 22,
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
                    hint: "Eenter ur email",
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
                SizedBox(height: MediaQuery.of(context).size.height * 0.03),
                Row(
                  children: [
                    Padding(
                      padding: EdgeInsets.only(
                        left: MediaQuery.of(context).size.width * 0.04,
                      ),
                      child: Text(
                        "Password",
                        style: TextStyle(
                          color: Color(0xff404147),
                          fontSize: 20,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: TextFormFieldHelper(
                    controller: password,
                    borderRadius: BorderRadius.circular(10),
                    hint: "password",
                    isPassword: true,
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.05),
                MaterialButton(
                  onPressed: () async {
                    if (formkey.currentState!.validate()) {
                      await login(email.text, password.text);
                      Navigator.of(
                        context,
                      ).pushReplacementNamed(HomeScreen.routename);
                    }
                  },
                  color: const Color(0xFF5F33E1),
                  minWidth: 400,
                  height: 52,

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Text(
                    "Login",
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                SizedBox(height: MediaQuery.of(context).size.height * 0.27),
                registerTextWidget(
                  text: 'Don’t have an account? ',
                  bottomText: 'Register',
                  route: Registerscreen(),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  login(String email, String password) async {
    try {
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
    } on FirebaseAuthException catch (e) {
      if (e.code == 'user-not-found') {
        print('No user found for that email.');
      } else if (e.code == 'wrong-password') {
        print('Wrong password provided for that user.');
      }
    }
  }
}
