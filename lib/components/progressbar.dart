import 'package:flutter/material.dart';
import 'dart:math' as math;

class NinjaStarProgressIndicator extends StatefulWidget {
  final double size;
  final int starCount;
  final Color starColor;
  final Duration animationDuration;

  const NinjaStarProgressIndicator({
    super.key,
    this.size = 800.0,
    this.starCount = 12,
    this.starColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 1500),
  });

  @override
  State<NinjaStarProgressIndicator> createState() => _NinjaStarProgressIndicatorState();
}

class _NinjaStarProgressIndicatorState extends State<NinjaStarProgressIndicator>
    with TickerProviderStateMixin {
  late AnimationController _masterController;
  late List<StarData> _stars;

  @override
  void initState() {
    super.initState();
    _generateStars();
    _initializeAnimations();
  }

  void _generateStars() {
    final random = math.Random();
    final tempStars = <StarData>[];

    for (int index = 0; index < widget.starCount; index++) {
      final margin = widget.size * 0.1;
      final availableWidth = widget.size - (margin * 2);
      final availableHeight = widget.size - (margin * 2);

      double x, y;
      bool validPosition = false;
      int attempts = 0;

      do {
        x = (random.nextDouble() * availableWidth) - (availableWidth / 2);
        y = (random.nextDouble() * availableHeight) - (availableHeight / 2);

        validPosition = true;
        final minDistance = widget.size * 0.08;
        final centerDistance = math.sqrt(x * x + y * y);

        if (centerDistance < widget.size * 0.12) {
          validPosition = false;
        }

        for (int i = 0; i < tempStars.length; i++) {
          final dx = x - tempStars[i].x;
          final dy = y - tempStars[i].y;
          final distance = math.sqrt(dx * dx + dy * dy);
          if (distance < minDistance) {
            validPosition = false;
            break;
          }
        }

        attempts++;
      } while (!validPosition && attempts < 50);

      tempStars.add(StarData(
        x: x,
        y: y,
        size: 12 + random.nextDouble() * 12,
        rotationSpeed: 0.3 + random.nextDouble() * 1.2,
        delayMultiplier: random.nextDouble(),
        phaseOffset: random.nextDouble() * 2 * math.pi, // Add phase offset
      ));
    }

    _stars = tempStars;
  }

  void _initializeAnimations() {
    // Use single controller instead of multiple controllers
    _masterController = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _masterController.repeat();
  }

  @override
  void dispose() {
    _masterController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Single AnimatedBuilder for all stars
          AnimatedBuilder(
            animation: _masterController,
            builder: (context, child) {
              return CustomPaint(
                size: Size(widget.size, widget.size),
                painter: AllStarsPainter(
                  stars: _stars,
                  animationValue: _masterController.value,
                  starColor: widget.starColor,
                ),
              );
            },
          ),

          // Center AI icon
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.starColor.withOpacity(0.1),
              border: Border.all(
                color: widget.starColor.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.auto_awesome,
              color: widget.starColor,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}

class StarData {
  final double x;
  final double y;
  final double size;
  final double rotationSpeed;
  final double delayMultiplier;
  final double phaseOffset;

  StarData({
    required this.x,
    required this.y,
    required this.size,
    required this.rotationSpeed,
    required this.delayMultiplier,
    required this.phaseOffset,
  });
}

// Optimized painter that draws all stars in one go
class AllStarsPainter extends CustomPainter {
  final List<StarData> stars;
  final double animationValue;
  final Color starColor;

  AllStarsPainter({
    required this.stars,
    required this.animationValue,
    required this.starColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    for (final star in stars) {
      // Calculate animated values based on phase offset
      final adjustedTime = (animationValue + star.delayMultiplier + star.phaseOffset) % 1.0;
      final scale = 0.3 + (0.9 * (0.5 + 0.5 * math.sin(adjustedTime * 2 * math.pi)));
      final opacity = 0.2 + (0.8 * (0.5 + 0.5 * math.sin(adjustedTime * 2 * math.pi)));
      final rotation = animationValue * 2 * math.pi * star.rotationSpeed;

      canvas.save();

      // Transform to star position
      canvas.translate(center.dx + star.x, center.dy + star.y);
      canvas.scale(scale);
      canvas.rotate(rotation);

      _drawStar(canvas, star.size, starColor.withOpacity(opacity));

      canvas.restore();
    }
  }

  void _drawStar(Canvas canvas, double size, Color color) {
    // Simplified star drawing without heavy blur effects
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final outerRadius = size / 2;
    final innerRadius = outerRadius * 0.4;
    const numSpikes = 8;

    final path = Path();

    for (int i = 0; i < numSpikes * 2; i++) {
      final angle = (i * math.pi) / numSpikes;
      final radius = i.isEven ? outerRadius : innerRadius;
      final x = radius * math.cos(angle);
      final y = radius * math.sin(angle);

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    path.close();

    // Draw star without heavy effects
    canvas.drawPath(path, paint);

    // Simple center dot
    final centerPaint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset.zero, 1.5, centerPaint);
  }

  @override
  bool shouldRepaint(AllStarsPainter oldDelegate) {
    return animationValue != oldDelegate.animationValue;
  }
}

// Alternative: Reduced animation version if you still have issues
class ReducedNinjaStarProgressIndicator extends StatefulWidget {
  final double size;
  final int starCount;
  final Color starColor;
  final Duration animationDuration;

  const ReducedNinjaStarProgressIndicator({
    super.key,
    this.size = 800.0,
    this.starCount = 8, // Reduced from 12
    this.starColor = Colors.white,
    this.animationDuration = const Duration(milliseconds: 2000), // Slower
  });

  @override
  State<ReducedNinjaStarProgressIndicator> createState() => _ReducedNinjaStarProgressIndicatorState();
}

class _ReducedNinjaStarProgressIndicatorState extends State<ReducedNinjaStarProgressIndicator>
    with SingleTickerProviderStateMixin { // Single ticker
  late AnimationController _controller;
  late List<StarData> _stars;

  @override
  void initState() {
    super.initState();
    _generateStars();

    _controller = AnimationController(
      duration: widget.animationDuration,
      vsync: this,
    );

    _controller.repeat();
  }

  void _generateStars() {
    final random = math.Random();
    final tempStars = <StarData>[];

    // Simpler star positioning - in a circle pattern
    for (int i = 0; i < widget.starCount; i++) {
      final angle = (i * 2 * math.pi) / widget.starCount;
      final radius = widget.size * 0.25 + random.nextDouble() * widget.size * 0.15;

      tempStars.add(StarData(
        x: radius * math.cos(angle),
        y: radius * math.sin(angle),
        size: 12 + random.nextDouble() * 8,
        rotationSpeed: 0.5 + random.nextDouble() * 0.5,
        delayMultiplier: i / widget.starCount,
        phaseOffset: random.nextDouble() * math.pi,
      ));
    }

    _stars = tempStars;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: widget.size,
      height: widget.size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return CustomPaint(
                size: Size(widget.size, widget.size),
                painter: SimpleStarsPainter(
                  stars: _stars,
                  animationValue: _controller.value,
                  starColor: widget.starColor,
                ),
              );
            },
          ),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: widget.starColor.withOpacity(0.1),
              border: Border.all(
                color: widget.starColor.withOpacity(0.3),
                width: 2,
              ),
            ),
            child: Icon(
              Icons.auto_awesome,
              color: widget.starColor,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}

class SimpleStarsPainter extends CustomPainter {
  final List<StarData> stars;
  final double animationValue;
  final Color starColor;

  SimpleStarsPainter({
    required this.stars,
    required this.animationValue,
    required this.starColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    for (int i = 0; i < stars.length; i++) {
      final star = stars[i];
      final phase = (animationValue + star.delayMultiplier) % 1.0;
      final opacity = 0.3 + 0.7 * (0.5 + 0.5 * math.sin(phase * 2 * math.pi));

      final paint = Paint()
        ..color = starColor.withOpacity(opacity)
        ..style = PaintingStyle.fill;

      final position = Offset(
        center.dx + star.x,
        center.dy + star.y,
      );

      // Simple circle instead of complex star shape
      canvas.drawCircle(position, star.size / 3, paint);
    }
  }

  @override
  bool shouldRepaint(SimpleStarsPainter oldDelegate) {
    return animationValue != oldDelegate.animationValue;
  }
}