import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:taskyy/models/task_model.dart';
import 'package:taskyy/wedgits/radio_buttom_widget.dart';
import 'package:taskyy/firebase/firebase_Tasks.dart';

class taskItemWidget extends StatelessWidget {
  const taskItemWidget({super.key, required this.task});
  final TaskModel task;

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
        spacing: 10,
        children: [
          TaskCheckButton(
            initialValue: task.isDone,
            onChanged: (value) {
              FirebaseTasks.updateTask(
                TaskModel(
                  id: task.id,
                  title: task.title,
                  date: task.date,
                  priority: task.priority,
                  isDone: value,
                  description: task.description,
                ),
              );
            },
          ),

          GestureDetector(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 5,
              children: [
                Text(
                  task.title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff404147),
                  ),
                ),
                Text(
                  DateFormat('EEEE, MMM d, yyyy').format(task.date),
                  style: TextStyle(fontSize: 16),
                ),
              ],
            ),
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
                  task.priority.toString(),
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
