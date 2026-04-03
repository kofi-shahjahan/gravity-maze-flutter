import 'package:flutter/material.dart';
import 'package:project_gravity_maze/widgets/level_complete_banner.dart';
import '../widgets/black_hole.dart';
import '../widgets/ball.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'dart:math';
import '../widgets/goal.dart';
import '../models/level_data.dart';
import 'win_screen.dart';
import '../widgets/wall.dart';
import 'package:audioplayers/audioplayers.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> {
  double ballX = 0;
  double ballY = 0;
  bool levelComplete = false;
  bool _initialized = false;
  double screenWidth = 0;
  double screenHeight = 0;
  int currentLevel = 0;
  int deathCount = 0;
  final AudioPlayer _audioPlayer = AudioPlayer();
  final Stopwatch _stopwatch = Stopwatch();

  void _playSound(String fileName) {
    _audioPlayer.play(AssetSource('sounds/$fileName'));
  }

  bool _isTouchingWall() {
    return levels[currentLevel].walls.any((wall) {
      double wallLeft = wall.x * screenWidth;
      double wallTop = wall.y * screenHeight;
      double wallWidth = wall.width * screenWidth;
      double wallHeight = wall.height * screenHeight;
      return ballX + 30 > wallLeft &&
             ballX < wallLeft + wallWidth &&
             ballY + 30 > wallTop &&
             ballY < wallTop + wallHeight;
    });
  }

  void _resetBall() {
    ballX = screenWidth * levels[currentLevel].playerStartX - 15;
    ballY = screenHeight * levels[currentLevel].playerStartY - 15;
  }

  void _handleMovement(dynamic event) {
    if (event.x.abs() > 0.5) {
      double dx = event.x * -10;
      double stepX = dx.sign;
      for (int i = 0; i < dx.abs(); i++) {
        ballX += stepX;
        if (_isTouchingWall()) {
          ballX -= stepX;
          break;
        }
      }
    }

    if (event.y.abs() > 0.5) {
      double dy = event.y * 10;
      double stepY = dy.sign;
      for (int i = 0; i < dy.abs(); i++) {
        ballY += stepY;
        if (_isTouchingWall()) {
          ballY -= stepY;
          break;
        }
      }
    }

    ballX = ballX.clamp(0, screenWidth - 30);
    ballY = ballY.clamp(0, screenHeight - 30);
  }

  void _checkBlackHoles() {
    bool hitBlackHole = levels[currentLevel].blackHoles.any((bh) {
      double bhCenterX = bh.x * screenWidth + 20;
      double bhCenterY = bh.y * screenHeight + 20;
      double distance = sqrt(pow(ballX + 15 - bhCenterX, 2) + pow(ballY + 15 - bhCenterY, 2));
      return distance < 35;
    });

    if (hitBlackHole) {
      _resetBall();
      deathCount++;
      _playSound('death.mp3');
    }
  }

  void _checkGoal() {
    double goalCenterX = levels[currentLevel].goalX * screenWidth + 25;
    double goalCenterY = levels[currentLevel].goalY * screenHeight + 25;
    double distance = sqrt(pow(ballX + 15 - goalCenterX, 2) + pow(ballY + 15 - goalCenterY, 2));

    if (distance < 40) {
      levelComplete = true;
      if (currentLevel == levels.length - 1) {
        _playSound('victory.mp3');
        _stopwatch.stop();
        WidgetsBinding.instance.addPostFrameCallback((_) {
          Navigator.push(context, MaterialPageRoute(
            builder: (context) => WinScreen(deathCount: deathCount, timeElapsed: _stopwatch.elapsed),
          )).then((_) {
            setState(() {
              levelComplete = false;
              currentLevel = 0;
              _resetBall();
              deathCount = 0;
              _stopwatch.reset();
              _stopwatch.start();
            });
          });
        });
      } else {
        _playSound('goal.mp3');
      }
    }
  }

  void _startGame() {
    screenWidth = MediaQuery.of(context).size.width;
    screenHeight = MediaQuery.of(context).size.height;
    _resetBall();
    _stopwatch.start();
  }

  void _startAccelerometer() {
    accelerometerEventStream().listen((event) {
      if (levelComplete) return;
      setState(() {
        _handleMovement(event);
        _checkBlackHoles();
        _checkGoal();
      });
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_initialized) return;
    _initialized = true;
    _startGame();
    _startAccelerometer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          Goal(
            left: levels[currentLevel].goalX * screenWidth,
            top: levels[currentLevel].goalY * screenHeight,
          ),
          Ball(ballX: ballX, ballY: ballY),
          ...levels[currentLevel].walls.map((wall) => Wall(
            x: wall.x * screenWidth,
            y: wall.y * screenHeight,
            width: wall.width * screenWidth,
            height: wall.height * screenHeight,
          )),
          ...levels[currentLevel].blackHoles.map((bh) => BlackHole(
            left: bh.x * screenWidth,
            top: bh.y * screenHeight,
          )),
          levelComplete ? LevelCompleteBanner(onNextLevel: () {
            setState(() {
              levelComplete = false;
              currentLevel++;
              _resetBall();
            });
          }) : Container(),
        ],
      ),
    );
  }
}