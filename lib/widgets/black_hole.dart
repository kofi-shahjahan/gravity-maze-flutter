import 'package:flutter/material.dart';

class BlackHole extends StatelessWidget {
  const BlackHole({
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
          color: Colors.red,
        ),
        height: 40,
        width: 40,
      )
    );
  }
}