import 'package:flutter/material.dart';
import 'package:u_play/view/constant.dart';

class RectangleButton extends StatelessWidget {
  final String text;
  final Icon icon;
  const RectangleButton({super.key, required this.text, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 168,
      height: 54,
      decoration: BoxDecoration(
        color: const Color.fromRGBO(111, 97, 97, 0.35),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          icon,
          SizedBox(width: 6),
          Text(
            text,
            style: themeFontStyle.copyWith(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
