import 'dart:math';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import 'outfit_painter.dart';

// Extended character types → base image mapping + color filter
const _kBaseMap = {
  'luna':  'mizu',
  'yuki':  'sora',
  'hoshi': 'hana',
  'arco':  'kaze',
  'neon':  'tora',
};

const _kTypeFilters = <String, List<double>>{
  'luna':  [0.7, 0, 0.3, 0, 10,   0, 0.7, 0.5, 0, 0,    0.3, 0, 1.1, 0, 20,   0, 0, 0, 1, 0],
  'yuki':  [0.8, 0.1, 0.2, 0, 0,  0.1, 0.85, 0.2, 0, 10, 0.2, 0.1, 1.2, 0, 20, 0, 0, 0, 1, 0],
  'hoshi': [1.2, 0.1, 0, 0, 20,   0.1, 1.0, 0, 0, 10,   0, 0, 0.7, 0, 0,      0, 0, 0, 1, 0],
  'arco':  [1.2, 0, 0.1, 0, 0,    0, 1.2, 0.1, 0, 0,    0.1, 0.1, 1.2, 0, 0,  0, 0, 0, 1, 0],
  'neon':  [0.6, 0.1, 0.5, 0, 0,  0.1, 0.8, 0.5, 0, 20, 0.3, 0.2, 1.2, 0, 30, 0, 0, 0, 1, 0],
};

class CharacterDisplay extends StatefulWidget {
  final String type;
  final int level;
  final double hunger;
  final String mood; // thriving, happy, neutral, sad, critical
  final double size;
  final String? outfitId;
  final String? accessoryId;

  const CharacterDisplay({
    required this.type,
    required this.level,
    required this.hunger,
    this.mood = 'happy',
    this.size = 200,
    this.outfitId,
    this.accessoryId,
    super.key,
  });

  @override
  State<CharacterDisplay> createState() => _CharacterDisplayState();
}

class _CharacterDisplayState extends State<CharacterDisplay>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: _moodDuration)..repeat();
  }

  @override
  void didUpdateWidget(CharacterDisplay old) {
    super.didUpdateWidget(old);
    if (old.mood != widget.mood) {
      _ctrl.duration = _moodDuration;
    }
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  Duration get _moodDuration {
    switch (widget.mood) {
      case 'thriving': return const Duration(milliseconds: 1500);
      case 'happy':    return const Duration(milliseconds: 2200);
      case 'neutral':  return const Duration(milliseconds: 3200);
      case 'sad':      return const Duration(milliseconds: 4500);
      case 'critical': return const Duration(milliseconds: 350);
      default:         return const Duration(milliseconds: 2200);
    }
  }

  double get _bobAmplitude {
    switch (widget.mood) {
      case 'thriving': return 9.0;
      case 'happy':    return 6.0;
      case 'neutral':  return 3.0;
      case 'sad':      return 2.0;
      case 'critical': return 7.0;
      default:         return 6.0;
    }
  }

  double get _rotAmplitude {
    switch (widget.mood) {
      case 'sad':      return 0.05;
      case 'critical': return 0.14;
      default:         return 0.0;
    }
  }

  ColorFilter? get _moodFilter {
    switch (widget.mood) {
      case 'sad':
        return const ColorFilter.matrix([
          0.4, 0.4, 0.4, 0, 0,
          0.4, 0.4, 0.4, 0, 0,
          0.4, 0.4, 0.4, 0, 0,
          0,   0,   0,   1, 0,
        ]);
      case 'critical':
        return const ColorFilter.matrix([
          0.7, 0.2, 0.1, 0, 30,
          0.1, 0.3, 0.1, 0, 0,
          0.1, 0.1, 0.3, 0, 0,
          0,   0,   0,   1, 0,
        ]);
      default:
        return null;
    }
  }

  ColorFilter? get _activeFilter {
    if (_moodFilter != null) return _moodFilter;
    final m = _kTypeFilters[widget.type.toLowerCase()];
    if (m == null) return null;
    return ColorFilter.matrix(m);
  }

  String get _assetPath {
    final t = widget.type.toLowerCase();
    final base = _kBaseMap[t] ?? t;
    final l = widget.level.clamp(1, 4);
    return 'assets/characters/$base/stage_$l.jpg';
  }

  Color get _glowColor {
    switch (widget.mood) {
      case 'thriving': return const Color(0xFFFFD700);
      case 'critical': return AppColors.danger;
      case 'sad':      return Colors.blueGrey;
      default:         return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.size,
      height: widget.size,
      child: AnimatedBuilder(
        animation: _ctrl,
        builder: (_, child) {
          final t = _ctrl.value * 2 * pi;
          final dy = sin(t) * _bobAmplitude;
          final rot = sin(t) * _rotAmplitude;
          return Transform.translate(
            offset: Offset(0, dy),
            child: Transform.rotate(angle: rot, child: child),
          );
        },
        child: Stack(
          alignment: Alignment.center,
          children: [
            if (widget.outfitId != null)
              OutfitAura(outfitId: widget.outfitId!, size: widget.size),
            if (widget.outfitId == null) _GlowRing(ctrl: _ctrl, size: widget.size, color: _glowColor, mood: widget.mood),
            _buildImage(),
            if (widget.accessoryId != null)
              AccessoryOverlay(accessoryId: widget.accessoryId!, charSize: widget.size),
            _buildBadge(),
          ],
        ),
      ),
    );
  }

  Widget _buildImage() {
    Widget img = ClipRRect(
      borderRadius: BorderRadius.circular(widget.size * 0.44),
      child: Image.asset(
        _assetPath,
        width: widget.size * 0.88,
        height: widget.size * 0.88,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => Container(
          width: widget.size * 0.88,
          height: widget.size * 0.88,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.2),
            borderRadius: BorderRadius.circular(widget.size * 0.44),
          ),
          child: const Icon(Icons.person, color: AppColors.primary, size: 60),
        ),
      ),
    );
    final f = _activeFilter;
    if (f != null) img = ColorFiltered(colorFilter: f, child: img);
    return img;
  }

  Widget _buildBadge() => Positioned(
    bottom: widget.size * 0.02,
    right: widget.size * 0.02,
    child: Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        gradient: const LinearGradient(colors: [AppColors.primary, Color(0xFF5A3FC0)]),
        borderRadius: BorderRadius.circular(12),
        boxShadow: [BoxShadow(color: AppColors.primary.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 3))],
      ),
      child: Text('Lv ${widget.level}',
        style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
    ),
  );
}

class _GlowRing extends StatelessWidget {
  final AnimationController ctrl;
  final double size;
  final Color color;
  final String mood;

  const _GlowRing({required this.ctrl, required this.size, required this.color, required this.mood});

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: ctrl,
    builder: (_, __) {
      final pulse = (sin(ctrl.value * 2 * pi) + 1) / 2;
      final opacity = mood == 'thriving'
          ? 0.35 + pulse * 0.3
          : mood == 'critical'
              ? 0.4 + pulse * 0.25
              : 0.25 + pulse * 0.1;
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [color.withOpacity(opacity), Colors.transparent],
            stops: const [0.35, 1.0],
          ),
        ),
      );
    },
  );
}
