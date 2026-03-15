import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../core/theme/app_colors.dart';
import 'character_svg_data.dart';

class CharacterDisplay extends StatelessWidget {
  final String type;
  final int level;
  final double hunger;
  final double size;

  const CharacterDisplay({
    required this.type,
    required this.level,
    required this.hunger,
    this.size = 200,
    super.key,
  });

  Color get _glowColor {
    if (hunger < 20) return AppColors.danger.withOpacity(0.5);
    if (hunger < 50) return AppColors.gold.withOpacity(0.4);
    return AppColors.primary.withOpacity(0.4);
  }

  @override
  Widget build(BuildContext context) {
    final svgString = CharacterSvgData.get(type, level);

    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Outer glow ring
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [_glowColor, Colors.transparent],
                stops: const [0.35, 1.0],
              ),
            ),
          ),

          // Character SVG
          SvgPicture.string(
            svgString,
            width: size * 0.88,
            height: size * 0.88,
            fit: BoxFit.contain,
          ),

          // Level badge
          Positioned(
            bottom: size * 0.02,
            right: size * 0.02,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, Color(0xFF5A3FC0)],
                ),
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withOpacity(0.5),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Text(
                'Lv $level',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
