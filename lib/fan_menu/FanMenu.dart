import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'FanMenuDelegate.dart';

class FanMenu extends StatelessWidget {
  final AnimationController controller;

  const FanMenu({required this.controller, super.key});

  @override
  Widget build(BuildContext context) {
    bool isClicked = false;
    return Stack(
      alignment: .center,
      children: [
        AnimatedBuilder(
          animation: controller,
          builder: (BuildContext context, Widget? child) {
            return Flow(
              clipBehavior: .antiAliasWithSaveLayer,
              delegate: Mydelegateflow(controller),
              children: [
                FloatingActionButton(
                  heroTag: "1",
                  onPressed: () {},
                  child: Icon(Icons.home),
                ),

                FloatingActionButton(
                  heroTag: "2",
                  onPressed: () {},
                  child: Icon(Icons.favorite),
                ),

                FloatingActionButton(
                  heroTag: "3",
                  onPressed: () {},
                  child: Icon(Icons.camera),
                ),

                FloatingActionButton(
                  heroTag: "4",
                  onPressed: () {},
                  child: Icon(Icons.person),
                ),
                FloatingActionButton(
                  heroTag: "4",
                  onPressed: () {},
                  child: Icon(Icons.person),
                ),
                FloatingActionButton(
                  heroTag: "4",
                  onPressed: () {},
                  child: Icon(Icons.person),
                ),
                FloatingActionButton(
                  heroTag: "4",
                  onPressed: () {},
                  child: Icon(Icons.person),
                ),
                FloatingActionButton(
                  heroTag: "4",
                  onPressed: () {},
                  child: Icon(Icons.person),
                ),
              ],
            );
          },
        ),
        FloatingActionButton(
          onPressed: () {
            if (isClicked) {
              isClicked = false;
              controller.reverse();
            } else {
              isClicked = true;
              controller.forward();
            }
          },
          child: Icon(Icons.add),
        ),
      ],
    );
  }
}
