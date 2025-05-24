import 'package:flutter/material.dart';

class BoundingBoxOverlay extends StatelessWidget {
  final List<Map<String, dynamic>> predictions;
  final double videoWidth;
  final double videoHeight;

  const BoundingBoxOverlay({
    super.key,
    required this.predictions,
    required this.videoWidth,
    required this.videoHeight,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: predictions.map((prediction) {
        final x = prediction['x'] - prediction['width'] / 2;
        final y = prediction['y'] - prediction['height'] / 2;
        final width = prediction['width'];
        final height = prediction['height'];
        final label = prediction['class'];
        final confidence = (prediction['confidence'] * 100).toStringAsFixed(1);

        return Positioned(
          left: x,
          top: y,
          width: width,
          height: height,
          child: Container(
            decoration: BoxDecoration(
              border: Border.all(color: Colors.red, width: 2),
            ),
            child: Text(
              '$label ($confidence%)',
              style: const TextStyle(
                backgroundColor: Colors.red,
                color: Colors.white,
                fontSize: 12,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}