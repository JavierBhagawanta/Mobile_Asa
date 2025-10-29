import 'dart:math';
import 'package:flutter/material.dart';

class MoodCard extends StatelessWidget {
  final String name;
  final IconData icon;
  final Color color;
  final bool isActive;
  final AnimationController floatController;
  final VoidCallback onTap;

  const MoodCard({
    super.key,
    required this.name,
    required this.icon,
    required this.color,
    required this.isActive,
    required this.floatController,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final lift = sin(floatController.value * pi * 2) * 6;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedBuilder(
        animation: floatController,
        builder: (context, _) {
          return Transform.translate(
            offset: Offset(0, isActive ? lift : 0),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeOutBack,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: isActive
                      ? [color, color.withAlpha(180)]
                      : [color.withAlpha(70), Colors.white],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(isActive ? 28 : 16),
                boxShadow: [
                  BoxShadow(
                    color: color.withAlpha(isActive ? 150 : 60),
                    blurRadius: isActive ? 25 : 10,
                    spreadRadius: isActive ? 4 : 1,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      icon,
                      size: isActive ? 70 : 50,
                      color: isActive ? Colors.white : color,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      name,
                      style: TextStyle(
                        fontSize: isActive ? 20 : 16,
                        fontWeight: FontWeight.bold,
                        color: isActive ? Colors.white : Colors.black87,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
