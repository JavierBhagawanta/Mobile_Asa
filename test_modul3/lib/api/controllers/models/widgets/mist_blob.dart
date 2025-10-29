import 'package:flutter/material.dart';

class MistBlob extends StatelessWidget {
  final double size;
  final Color color;

  const MistBlob({
    super.key,
    required this.size,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color.withOpacity(0.35),
            Colors.transparent,
          ],
          stops: const [0.3, 1.0],
        ),
      ),
    );
  }
}
