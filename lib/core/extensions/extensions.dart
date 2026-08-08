import 'package:flutter/material.dart';

extension NavigationExtension on BuildContext {
  void pop() => Navigator.pop(this);
}

extension PaddingExtension on num {
  EdgeInsets padHorizontal() => EdgeInsets.symmetric(horizontal: toDouble());
  EdgeInsets padVertical() => EdgeInsets.symmetric(vertical: toDouble());
  EdgeInsets padAll() => EdgeInsets.all(toDouble());
}
