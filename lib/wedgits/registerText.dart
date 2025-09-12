import 'package:flutter/material.dart';
import 'package:taskyy/Screens/RegisterScreen.dart';

class registerTextWidget extends StatelessWidget {
  late String bottomText;
  late final String text;
  late Widget route;
  registerTextWidget({
    super.key,
    required this.text,
    required this.bottomText,
    required this.route,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          text,
          style: TextStyle(
            color: Colors.black,
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
        ),

        GestureDetector(
          onTap: () {
            Navigator.of(
              context,
            ).pushReplacement(MaterialPageRoute(builder: (context) => route));
          },

          child: Text(
            bottomText,
            style: TextStyle(
              color: Color(0xffFF3951),
              fontSize: 14,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}
