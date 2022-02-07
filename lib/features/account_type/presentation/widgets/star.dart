import 'package:flutter/material.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';

class Star extends StatelessWidget {
  final Color color;
  Star({super.key, required this.color});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(4),
      width: 24,
      height: 24,
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(16)),
      child: Center(
        child: Icon(
          Icons.star,
          color: white,
          size: 16,
        ),
      ),
    );
  }
}
