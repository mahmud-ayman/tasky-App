import 'package:flutter/material.dart';
import 'package:taskyy/models/task_model.dart';

class TaskCheckButton extends StatefulWidget {
  final bool initialValue;
  final ValueChanged<bool>? onChanged;

  const TaskCheckButton({
    super.key,
    required this.initialValue,
    this.onChanged,
  });

  @override
  State<TaskCheckButton> createState() => _TaskCheckButtonState();
}

class _TaskCheckButtonState extends State<TaskCheckButton> {
  late bool isDone;

  @override
  void initState() {
    super.initState();
    isDone = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        setState(() {
          isDone = !isDone;
        });
        widget.onChanged?.call(isDone);
      },
      child: CircleAvatar(
        
        radius: 14,
        backgroundColor: isDone
            ? Colors.green
            : const Color.fromARGB(255, 226, 4, 4),
        child: isDone
        
            ? const Icon(Icons.check, color: Colors.white, size: 16)
            : null,

        foregroundColor: isDone ? Colors.white : Colors.grey,
      ),
    );
  }
}
