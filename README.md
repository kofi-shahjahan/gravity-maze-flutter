# Gravity Maze

A Flutter maze game where you tilt your phone to roll a ball through increasingly challenging levels, avoiding black holes and navigating walls to reach the goal.

## Requirements

- A physical iOS or Android device (the accelerometer cannot be tested on a simulator)

## Getting Started

1. Clone the repository
2. Install dependencies:
```
   flutter pub get
```
3. Plug in your phone and run:
```
   flutter run
```

## How to Play

- Tilt your phone to roll the ball
- Reach the orange goal to complete the level
- Avoid the red black holes — they'll reset your position
- Navigate through 4 levels of increasing difficulty
- Try to complete all levels with as few deaths and as little time as possible!

## Adding Custom Levels

Levels are defined in `lib/models/level_data.dart`. Add a new `Level` to the `levels` list with the following properties — all positions are fractions of the screen size (0.0 to 1.0):
```dart
Level(
  goalX: 0.8,           // goal horizontal position
  goalY: 0.1,           // goal vertical position
  playerStartX: 0.5,    // optional, defaults to center
  playerStartY: 0.5,    // optional, defaults to center
  blackHoles: [         // optional, defaults to none
    BlackHolePosition(x: 0.5, y: 0.5),
  ],
  walls: [              // optional, defaults to none
    WallData(x: 0.3, y: 0.2, width: 0.05, height: 0.4),
  ],
)
```

## Credits

Sound effects by [Koi Roylers](https://pixabay.com/users/koiroylers-44305058/), [Jurij](https://pixabay.com/users/soundreality-31074404/), and [freesound_community](https://pixabay.com/users/freesound_community-46691455/) from [Pixabay](https://pixabay.com/sound-effects/)