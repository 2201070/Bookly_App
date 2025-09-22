import 'package:bookly_app/core/style.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class rating extends StatelessWidget {
  const rating({
    super.key,
    this.mainAxisAlignment = MainAxisAlignment.start,
    required this.ratting,
    required this.count,
  });
  final MainAxisAlignment mainAxisAlignment;
  final int ratting;
  final int count;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Icon(FontAwesomeIcons.solidStar, color: Colors.amber, size: 20),
        SizedBox(width: 6),
        Text('$ratting', style: style.sizetext18),
        SizedBox(width: 6),
        Text('($count)', style: style.small),
      ],
    );
  }
}
