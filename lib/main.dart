import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_widgets_practice/fan_menu/FanMenuDelegate.dart';

import 'fan_menu/FanMenu.dart';

void main() {
  runApp(const ContainerPractice());
}

class ContainerPractice extends StatefulWidget {
  const ContainerPractice({super.key});
  @override
  State<ContainerPractice> createState() => _ContainerPracticeState();
}

class _ContainerPracticeState extends State<ContainerPractice>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;
  @override
  void initState() {
    controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 500),
    );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    bool isClicked = false;
    return MaterialApp(
      title: "Container Exploration",
      home: SafeArea(
        child: Scaffold(body: FanMenu(controller: controller)),
      ),
    );
  }
}
