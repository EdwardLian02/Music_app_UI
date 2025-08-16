import 'package:flutter/material.dart';

class SmallCircleButton extends StatelessWidget {
  final Icon icon;
  const SmallCircleButton({super.key, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 30,
      width: 30,
      decoration: const BoxDecoration(
        color: Color.fromRGBO(111, 97, 97, 0.35),
        shape: BoxShape.circle,
      ),
      child: icon,
    );
  }
}
