import 'package:flutter/material.dart';

class Wall extends StatelessWidget {
  const Wall({super.key, required this.x, required this.y, required this.width, required this.height});

  final double x;
  final double y;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: x,
      top: y,
      child: Container(
        width: width,
        height: height,
        color: Colors.grey[800],
      )
    );
  }
}