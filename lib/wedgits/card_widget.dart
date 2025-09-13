import 'package:flutter/material.dart';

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
