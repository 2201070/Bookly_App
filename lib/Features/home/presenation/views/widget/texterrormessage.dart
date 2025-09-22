import 'package:bookly_app/core/style.dart';
import 'package:flutter/material.dart';

class Texterrormessage extends StatelessWidget {
  const Texterrormessage({super.key, required this.errormaeeage});
  final String errormaeeage;
  @override
  Widget build(BuildContext context) {
    return Text(errormaeeage, style: style.sizetext18);
  }
}
