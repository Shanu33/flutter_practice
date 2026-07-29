import 'dart:math';

import 'package:flutter/cupertino.dart';

class Mydelegateflow extends FlowDelegate {
  final Animation<double> animation;

  final centerX = 605.5;
  final centerY = 313;
  Mydelegateflow(this.animation) : super(repaint: animation);

  @override
  void paintChildren(FlowPaintingContext context) {
    final radius =
        animation.value *
        (context.childCount * 14); //the bracket one is for radius

    for (int i = 0; i < context.childCount; i++) {
      final angle =
          (pi / (context.childCount / 2)) *
          i; //the brakcet one is for no of fraction of PI
      final x = centerX + radius * cos(angle);
      final y = centerY + radius * sin(angle);
      context.paintChild(i, transform: Matrix4.translationValues(x, y, 0));
    }
  }

  @override
  bool shouldRepaint(covariant Mydelegateflow oldDelegate) => false; // when animation is declared, if not then use compare Radius and oldDelaegate.radius and return there bool result
}
