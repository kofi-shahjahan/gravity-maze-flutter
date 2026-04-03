import 'package:flutter/material.dart';

class LevelCompleteBanner extends StatelessWidget {
  const LevelCompleteBanner({super.key, required this.onNextLevel});

  final VoidCallback onNextLevel;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: Colors.white.withValues(alpha: 0.8),
      padding: EdgeInsets.all(20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Level Complete!',
            style: TextStyle(
              fontSize: 30, 
              fontWeight: FontWeight.bold,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 20,),
          ElevatedButton(
            onPressed: onNextLevel, 
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.lightBlueAccent,
            ),
            child: Text(
              'Next Level',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold
              ),
            ),
          ),
        ],
      ),
    
    );
  }
}