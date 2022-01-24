import 'package:flutter/material.dart';

import '../../../../core/utils/colors.dart';

class CustomDivider extends StatelessWidget {
  final double indent;
  const CustomDivider({super.key, this.indent = 20});

  @override
  Widget build(BuildContext context) {
    return Divider(indent: indent, endIndent: indent, color: black.withOpacity(0.2));
  }
}
