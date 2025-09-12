import 'package:flutter/material.dart';
import 'package:taskyy/wedgits/bottomwidget.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  static const String routename = "tasksScreen";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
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

            taskItemWidget(
              title: "do math home work ",
              dateTime: DateTime.now(),
              isDone: true,
              priority: 1,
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

class taskItemWidget extends StatelessWidget {
  const taskItemWidget({
    super.key,
    required this.title,
    required this.dateTime,
    required this.priority,
    required this.isDone,
  });
  final String title;
  final DateTime dateTime;
  final int priority;
  final bool isDone;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 10),
      padding: EdgeInsets.symmetric(vertical: 10, horizontal: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Color(0xff6e6a7c), width: 2),
      ),
      child: Row(
        children: [
          Radio(value: false, groupValue: false, onChanged: (value) {}),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 5,
            children: [
              Text(
                "do math home work ",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff404147),
                ),
              ),
              Text("today at  16:00", style: TextStyle(fontSize: 16)),
            ],
          ),
          Spacer(flex: 1),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 5, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: Color(0xff6e6a7c), width: 2),
            ),
            child: Row(
              children: [
                Image.asset("assets/images/flag.png"),
                Text(
                  "1",
                  style: TextStyle(color: Color(0xff404147), fontSize: 16),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
