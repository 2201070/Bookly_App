import 'package:flutter/material.dart';

class iconbuttonpage2 extends StatelessWidget {
  const iconbuttonpage2({
    super.key,
    required this.text,
    required this.color,
    this.borderRadius,
    required this.onPressed,
  });
  final String text;
  final Color color;
  final BorderRadius? borderRadius;
  final void Function() onPressed;
  @override
  Widget build(BuildContext context) {
    return IconButton(
      padding: EdgeInsets.zero,
      onPressed: onPressed,
      icon: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: borderRadius ?? BorderRadius.circular(10),
        ),
        height: 53,
        width: 170,
        child: Center(
          child: Text(
            text,
            style: TextStyle(
              color: Colors.black,
              fontSize: 17,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}
