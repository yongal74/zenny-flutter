import 'dart:math';
import 'package:flutter/material.dart';

/// Character-type aware ambient background for the home scene.
/// Replaces the old SVG backgrounds with soft gradient + bokeh effects.
class CharacterSceneBg extends StatelessWidget {
  final String type;
  final double width;
  final double height;

  const CharacterSceneBg({
    required this.type,
    required this.width,
    required this.height,
    super.key,
  });

  static Map<String, _Palette> get _palettes => {
    'hana': const _Palette(
      sky1: Color(0xFFFFD6E7),
      sky2: Color(0xFFFFC2D4),
      sky3: Color(0xFF9D4EDD),
      ground1: Color(0xFFFFB3C6),
      ground2: Color(0xFFFF85A1),
      bokeh: [Color(0xFFFF85A1), Color(0xFFFFB3C6), Color(0xFFC77DFF), Color(0xFFFFD6FF)],
    ),
    'sora': const _Palette(
      sky1: Color(0xFFCAF0F8),
      sky2: Color(0xFF90E0EF),
      sky3: Color(0xFF0096C7),
      ground1: Color(0xFF48CAE4),
      ground2: Color(0xFF0096C7),
      bokeh: [Color(0xFFADE8F4), Color(0xFF90E0EF), Color(0xFFFFFFFF), Color(0xFFCAF0F8)],
    ),
    'tora': const _Palette(
      sky1: Color(0xFFFFE8CC),
      sky2: Color(0xFFFFCA99),
      sky3: Color(0xFFE07B39),
      ground1: Color(0xFFFFAA6B),
      ground2: Color(0xFFE07B39),
      bokeh: [Color(0xFFFFD166), Color(0xFFFFAA6B), Color(0xFFFFE8CC), Color(0xFFFF8C42)],
    ),
    'mizu': const _Palette(
      sky1: Color(0xFFA8EDEA),
      sky2: Color(0xFF4ECDC4),
      sky3: Color(0xFF00897B),
      ground1: Color(0xFF26C6DA),
      ground2: Color(0xFF00897B),
      bokeh: [Color(0xFFA8EDEA), Color(0xFF4ECDC4), Color(0xFFE0FFFD), Color(0xFF80DEEA)],
    ),
    'kaze': const _Palette(
      sky1: Color(0xFFDCEDC8),
      sky2: Color(0xFFA5D6A7),
      sky3: Color(0xFF388E3C),
      ground1: Color(0xFF81C784),
      ground2: Color(0xFF388E3C),
      bokeh: [Color(0xFFA8E6CF), Color(0xFFDCEDC8), Color(0xFFFFFFFF), Color(0xFF81C784)],
    ),
  };

  _Palette get _p => _palettes[type.toLowerCase()] ?? _palettes['hana']!;

  @override
  Widget build(BuildContext context) {
    final p = _p;
    return SizedBox(
      width: width,
      height: height,
      child: Stack(
        children: [
          // Sky gradient
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [p.sky1, p.sky2, p.sky3],
                stops: const [0.0, 0.6, 1.0],
              ),
            ),
          ),

          // Ground mist at bottom
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: height * 0.28,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    p.ground1.withOpacity(0.0),
                    p.ground1.withOpacity(0.35),
                    p.ground2.withOpacity(0.55),
                  ],
                ),
              ),
            ),
          ),

          // Bokeh circles
          ..._buildBokeh(p, width, height),

          // Top vignette
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: height * 0.25,
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.white.withOpacity(0.18),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _buildBokeh(_Palette p, double w, double h) {
    final rand = Random(42 + type.hashCode);
    final items = <Widget>[];
    const count = 18;
    for (int i = 0; i < count; i++) {
      final x = rand.nextDouble() * w;
      final y = rand.nextDouble() * h * 0.85;
      final r = 8.0 + rand.nextDouble() * 40;
      final color = p.bokeh[rand.nextInt(p.bokeh.length)];
      final opacity = 0.08 + rand.nextDouble() * 0.22;
      items.add(Positioned(
        left: x - r,
        top: y - r,
        child: Container(
          width: r * 2,
          height: r * 2,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: color.withOpacity(opacity),
          ),
        ),
      ));
    }
    return items;
  }
}

class _Palette {
  final Color sky1, sky2, sky3;
  final Color ground1, ground2;
  final List<Color> bokeh;
  const _Palette({
    required this.sky1,
    required this.sky2,
    required this.sky3,
    required this.ground1,
    required this.ground2,
    required this.bokeh,
  });
}
