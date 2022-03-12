import 'package:flutter/material.dart';
import 'package:yalla_gai_driver/core/utils/colors.dart';
import 'package:flutter_swipe_button/flutter_swipe_button.dart';

class CustomSwipeButton extends StatefulWidget {
  final void Function()? onSwipe;
  String text;
  CustomSwipeButton({Key? key, required this.onSwipe, required this.text})
      : super(key: key);

  @override
  _CustomSwipeButtonState createState() => _CustomSwipeButtonState();
}

class _CustomSwipeButtonState extends State<CustomSwipeButton> {
  @override
  Widget build(BuildContext context) {
    return SwipeButton.expand(
      thumb: const Icon(
        Icons.double_arrow_rounded,
        color: white,
      ),
      borderRadius: BorderRadius.circular(12),
      activeThumbColor: primaryColor,
      activeTrackColor: Colors.grey.shade300,
      onSwipe: widget.onSwipe,
      child: Text(
        widget.text,
        style: Theme.of(context).textTheme.bodySmall!.copyWith(color: grey),
      ),
    );
  }
}
