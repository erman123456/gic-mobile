import 'package:flutter/material.dart';

class AssetEntity {
  final Widget icon;
  final String iso;
  final String name;
  final num rate;
  final String change;
  final num amount;
  final num idrApproximate;

  AssetEntity({
    required this.icon,
    required this.iso,
    required this.name,
    required this.rate,
    required this.change,
    required this.amount,
    required this.idrApproximate,
  });
}
