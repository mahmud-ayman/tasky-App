import 'package:flutter/material.dart';
import 'package:taskyy/wedgits/bottomwidget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const String routename = "home";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),

            Padding(
              padding: const EdgeInsets.all(15.0),
              child: Row(
                children: [
                  Image.asset("assets/images/Group 10.png"),
                  Spacer(flex: 1),
                  Image.asset("assets/images/logout.png"),
                  Text(" Log out", style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
            SizedBox(height: MediaQuery.of(context).size.height * 0.05),
            Image.asset("assets/images/welcome-logo.png"),
            SizedBox(height: MediaQuery.of(context).size.height * 0.03),

            Column(
              children: [
                Text(
                  "What do you want to do today?",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 15,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  "Tap + to add your tasks",
                  style: TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        shape: const CircleBorder(),
        backgroundColor: const Color(0xff24252c),
        child: Icon(Icons.add, size: 30),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (context) => const ShowModalWidget(),
          );
        },
      ),
    );
  }
}
