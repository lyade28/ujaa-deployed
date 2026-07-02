import 'package:flutter/material.dart';

import '../../../app/theme/app_theme.dart';

class FunBackground extends StatelessWidget {
  const FunBackground({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF3F8F2),
            Color(0xFFF7FBF6),
            Color(0xFFF1F6F2),
          ],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            top: -120,
            right: -110,
            child: _GlowBubble(
              size: 280,
              color: AppColors.accent.withValues(alpha: 0.25),
            ),
          ),
          Positioned(
            bottom: -140,
            left: -120,
            child: _GlowBubble(
              size: 300,
              color: AppColors.primary.withValues(alpha: 0.05),
            ),
          ),
          child,
        ],
      ),
    );
  }
}

class _GlowBubble extends StatelessWidget {
  const _GlowBubble({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color,
      ),
    );
  }
}
