import 'package:flutter/material.dart';

class Goal extends StatelessWidget {
  const Goal({
    super.key,
    required this.left,
    required this.top
  });

  final double left;
  final double top;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: left,
      top: top,
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.orangeAccent,
        ),
        height: 50,
        width: 50,
      )
    );
  }
}