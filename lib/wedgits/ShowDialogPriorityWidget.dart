import 'package:flutter/material.dart';
import 'package:taskyy/wedgits/card_widget.dart';

class ShowDialogPriorityWidget extends StatefulWidget {
  const ShowDialogPriorityWidget({super.key, required this.callback});
  final Function(int) callback;

  @override
  State<ShowDialogPriorityWidget> createState() =>
      _ShowDialogPriorityWidgetState();
}

class _ShowDialogPriorityWidgetState extends State<ShowDialogPriorityWidget> {
  List<int> selectedCards = List.generate(10, (index) => index + 1);
  int selectedNumber = 1;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Column(
        children: [
          const Text(
            'Add Priority',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xff404174),
            ),
          ),
          const Divider(color: Color(0xff979797)),
        ],
      ),
      content: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: selectedCards.map((num) {
          return GestureDetector(
            onTap: () {
              setState(() {
                selectedNumber = num;
                widget.callback(selectedNumber);
              });
            },
            child: cardsPriorityWidget(
              num: num,
              isselected: selectedNumber == num,
            ),
          );
        }).toList(),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context, selectedNumber);
          },
          child: const Text("OK"),
        ),
      ],
    );
  }
}

