import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

import '../../../../core/shared_widgets/custom_divider.dart';
import '../../../../core/utils/colors.dart';

class TextUnderLine extends StatelessWidget {
  final String text;

  const TextUnderLine({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding:  EdgeInsets.only(left: 9.w),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(text, style: Theme.of(context).textTheme.bodySmall!.copyWith(color: grey))),
        ),
        const CustomDivider(indent: 40)
      ]
    );
  }
}