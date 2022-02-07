import 'package:flutter/material.dart';

class Account {
  String name;
  Color color;
  bool incentives;
  bool offers;
  bool priorityOfRequest;
  bool lowestCommission;

  Account(
      {required this.name,
      required this.color,
      required this.incentives,
      required this.offers,
      required this.lowestCommission,
      required this.priorityOfRequest});
}
