import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';

class CharacterStatsWidget extends StatelessWidget {
  final double stability;
  final double innerEnergy;
  final double vitality;
  final double happiness;
  final String mood;

  const CharacterStatsWidget({
    required this.stability,
    required this.innerEnergy,
    required this.vitality,
    required this.happiness,
    this.mood = 'happy',
    super.key,
  });

  String get _moodEmoji {
    switch (mood) {
      case 'thriving': return '✨ Thriving';
      case 'happy':    return '😊 Happy';
      case 'neutral':  return '😐 Neutral';
      case 'sad':      return '😢 Sad';
      case 'critical': return '⚠️ Critical';
      default:         return '😊 Happy';
    }
  }

  Color get _moodColor {
    switch (mood) {
      case 'thriving': return const Color(0xFFFFD700);
      case 'happy':    return const Color(0xFF4CAF8B);
      case 'neutral':  return AppColors.textSecondary;
      case 'sad':      return Colors.blueGrey;
      case 'critical': return AppColors.danger;
      default:         return AppColors.primary;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Character Stats',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 14, fontWeight: FontWeight.w700)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: _moodColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: _moodColor.withOpacity(0.4)),
                ),
                child: Text(_moodEmoji,
                  style: TextStyle(color: _moodColor, fontSize: 11, fontWeight: FontWeight.w600)),
              ),
            ],
          ),
          const SizedBox(height: 12),
          _StatRow(emoji: '💜', label: 'Calm', color: const Color(0xFF9C6FD6), value: stability,
            hint: 'Restore with meditation'),
          const SizedBox(height: 8),
          _StatRow(emoji: '💚', label: 'Energy', color: const Color(0xFF4CAF8B), value: innerEnergy,
            hint: 'Restore with breathing'),
          const SizedBox(height: 8),
          _StatRow(emoji: '🧡', label: 'Vitality', color: const Color(0xFFFF8C42), value: vitality,
            hint: 'Restore with coaching'),
          const SizedBox(height: 8),
          _StatRow(emoji: '💛', label: 'Happy', color: const Color(0xFFFFD166), value: happiness,
            hint: 'Restore with check-in'),
        ],
      ),
    );
  }
}

class _StatRow extends StatelessWidget {
  final String emoji;
  final String label;
  final Color color;
  final double value;
  final String hint;

  const _StatRow({
    required this.emoji,
    required this.label,
    required this.color,
    required this.value,
    required this.hint,
  });

  @override
  Widget build(BuildContext context) {
    final pct = (value / 100).clamp(0.0, 1.0);
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 6),
        SizedBox(
          width: 42,
          child: Text(label,
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w500)),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: pct),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOut,
              builder: (_, v, __) => LinearProgressIndicator(
                value: v,
                backgroundColor: AppColors.surface3,
                valueColor: AlwaysStoppedAnimation<Color>(color),
                minHeight: 7,
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 28,
          child: Text(value.toInt().toString(),
            style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.w700),
            textAlign: TextAlign.right),
        ),
      ],
    );
  }
}
