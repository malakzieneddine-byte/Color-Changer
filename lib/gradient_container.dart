import 'dart:math';
import 'package:flutter/material.dart';

class GradientContainer extends StatefulWidget {
  const GradientContainer({super.key});

  @override
  State<GradientContainer> createState() => _GradientContainerState();
}

class _GradientContainerState extends State<GradientContainer> {
  int red = 33;
  int green = 5;
  int blue = 109;

  Color get _currentColor => Color.fromARGB(255, red, green, blue);

  Alignment _begin = Alignment.topLeft;
  Alignment _end = Alignment.bottomRight;
  String _directionName = 'Top-Left → Bottom-Right';

  final Random _random = Random();

  void _changeColor() {
    setState(() {
      red = _random.nextInt(256);
      green = _random.nextInt(256);
      blue = _random.nextInt(256);
    });
  }

  void _changeDirection() {
    setState(() {
      int dir = _random.nextInt(4);
      switch (dir) {
        case 0:
          _begin = Alignment.topCenter;
          _end = Alignment.bottomCenter;
          _directionName = 'Horizontal';
          break;
        case 1:
          _begin = Alignment.centerLeft;
          _end = Alignment.centerRight;
          _directionName = 'Vertical';
          break;
        case 2:
          _begin = Alignment.topLeft;
          _end = Alignment.bottomRight;
          _directionName = 'Left-Right';
          break;
        case 3:
          _begin = Alignment.topRight;
          _end = Alignment.bottomLeft;
          _directionName = 'Right-Left';
          break;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [_currentColor, Colors.black, _currentColor],
            begin: _begin,
            end: _end,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(height: 20),
              TextButton(
                onPressed: _changeColor,
                style: TextButton.styleFrom(
                  side: const BorderSide(color: Colors.black, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text('Change Color'),
              ),
              const SizedBox(height: 10),
              Text(
                'Red: $red   Green: $green   Blue: $blue',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
              const SizedBox(height: 20),
              TextButton(
                onPressed: _changeDirection,
                style: TextButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 12,
                  ),
                ),
                child: const Text('Change Direction'),
              ),
              const SizedBox(height: 10),
              Text(
                'Direction: $_directionName',
                style: const TextStyle(color: Colors.white, fontSize: 20),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
