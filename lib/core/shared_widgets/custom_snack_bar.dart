import 'package:flutter/material.dart';

import '../utils/colors.dart';

void showCustomSnackbar(BuildContext context, String text) {
  final snackBar = SnackBar(
    content: Text(
      text,
      style: Theme.of(context).textTheme.bodyMedium!.copyWith(color: white),
    ),
  );

  ScaffoldMessenger.of(context).showSnackBar(snackBar);
}
