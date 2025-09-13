import 'package:flutter/material.dart';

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
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xff404147),
                ),
              ),
              Text("$dateTime", style: TextStyle(fontSize: 16)),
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
                  priority.toString(),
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
