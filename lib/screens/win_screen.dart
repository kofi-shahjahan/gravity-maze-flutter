import 'package:flutter/material.dart';

class WinScreen extends StatelessWidget {
  const WinScreen({super.key, required this.deathCount, required this.timeElapsed});

  final int deathCount;
  final Duration timeElapsed;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You win!', style: TextStyle(fontSize: 60, color: Colors.white, fontWeight: FontWeight.bold),),
            SizedBox(height: 5,),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 40.0),
              child: Text(
                'You completed all levels with ${deathCount > 0 ? '$deathCount' : 'no'} death${deathCount != 1 ? 's' : ''} in a time of ${timeElapsed.inMinutes}:${(timeElapsed.inSeconds % 60).toString().padLeft(2, '0')}.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, color: const Color.fromARGB(255, 161, 227, 86)),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                backgroundColor: Colors.white,
              ),
              onPressed: Navigator.of(context).pop, 
              child: Text(
                'Play Again',
                style: TextStyle(
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}