const List<Level> levels = [
  Level(
    goalX: 0.8,
    goalY: 0.1,
  ),
  Level(
    goalX: 0.8,
    goalY: 0.1,
    playerStartX: 0.1,
    playerStartY: 0.85,
    walls: [
      WallData(x: 0.0, y: 0.3, width: 0.6, height: 0.05),
      WallData(x: 0.4, y: 0.55, width: 0.6, height: 0.05),
      WallData(x: 0.0, y: 0.75, width: 0.55, height: 0.05),
    ],
  ),
  Level(
    goalX: 0.1,
    goalY: 0.85,
    playerStartX: 0.9,
    playerStartY: 0.1,
    blackHoles: [
      BlackHolePosition(x: 0.25, y: 0.35),
      BlackHolePosition(x: 0.47, y: 0.62),
    ],
    walls: [
      WallData(x: 0.4, y: 0.15, width: 0.05, height: 0.45),
      WallData(x: 0.4, y: 0.7, width: 0.05, height: 0.3),
      WallData(x: 0.0, y: 0.5, width: 0.3, height: 0.03),
    ],
  ),
  Level(
    goalX: 0.8,
    goalY: 0.89,
    playerStartX: 0.1,
    playerStartY: 0.1,
    blackHoles: [
      BlackHolePosition(x: 0.45, y: 0.42),
      BlackHolePosition(x: 0.76, y: 0.72),
      BlackHolePosition(x: 0.57, y: 0.02),
      BlackHolePosition(x: 0.4, y: 0.91),
    ],
    walls: [
      WallData(x: 0.3, y: 0.2, width: 0.05, height: 0.4),
      WallData(x: 0.3, y: 0.7, width: 0.05, height: 0.3),
      WallData(x: 0.6, y: 0.1, width: 0.05, height: 0.3),
      WallData(x: 0.6, y: 0.5, width: 0.05, height: 0.35),
      WallData(x: 0.15, y: 0.57, width: 0.15, height: 0.03),
      WallData(x: 0.35, y: 0.37, width: 0.25, height: 0.03),
    ],
  ),
];


class Level {
  final List<BlackHolePosition> blackHoles;
  final double goalX;
  final double goalY;
  final double playerStartX;
  final double playerStartY;
  final List<WallData> walls;

  const Level({
    required this.goalX,
    required this.goalY,
    this.playerStartX = 0.5,
    this.playerStartY = 0.5,
    this.walls = const [],
    this.blackHoles = const [],
  });
}

class BlackHolePosition {
  final double x;
  final double y;
  
  const BlackHolePosition({required this.x, required this.y});
}

class WallData {
  final double x;
  final double y;
  final double width;
  final double height;

  const WallData({
    required this.x,
    required this.y,
    required this.width,
    required this.height,
  });
}