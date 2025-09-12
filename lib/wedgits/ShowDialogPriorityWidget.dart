import 'package:flutter/material.dart';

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

class cardsPriorityWidget extends StatelessWidget {
  const cardsPriorityWidget({
    super.key,
    required this.num,
    required this.isselected,
  });

  final int num;
  final bool isselected;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 50,
      height: 60,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        border: isselected
            ? null
            : Border.all(color: const Color(0xff6e6a7c), width: 2),
        borderRadius: BorderRadius.circular(5),
        color: isselected ? const Color(0xff404174) : Colors.transparent,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            "assets/images/flag.png",
            color: isselected ? Colors.white : null,
            width: 24,
            height: 24,
          ),
          Text(
            num.toString(),
            style: TextStyle(
              color: isselected ? Colors.white : const Color(0xff404174),
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
