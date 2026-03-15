import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../core/providers/character_provider.dart';
import '../../core/providers/coin_provider.dart';
import '../../shared/widgets/character_display.dart';
import '../../shared/widgets/character_scene_bg.dart';
import '../../shared/widgets/character_picker_sheet.dart';
import '../../shared/widgets/character_stats_widget.dart';
import '../../shared/widgets/exp_bar.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charDataAsync = ref.watch(characterDataProvider);
    final charData = charDataAsync.valueOrNull ?? const CharacterData();

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _HeaderBar(charData: charData),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  _CharacterScene(charData: charData),
                  const SizedBox(height: 6),
                  _CharacterInfo(),
                ],
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _ExpSection(charData: charData),
                    const SizedBox(height: 12),
                    CharacterStatsWidget(
                      stability:   charData.stability,
                      innerEnergy: charData.innerEnergy,
                      vitality:    charData.vitality,
                      happiness:   charData.happiness,
                      mood:        charData.mood,
                    ),
                    const SizedBox(height: 24),
                    _QuickActions(),
                    const SizedBox(height: 24),
                    _ThisWeek(),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeaderBar extends ConsumerWidget {
  final CharacterData charData;
  const _HeaderBar({required this.charData});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userData = ref.watch(userDataProvider).valueOrNull;
    final coins = userData?.zenCoins ?? 0;
    final streak = userData?.streak ?? 0;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        _Chip(emoji: '🪙', value: '$coins', color: AppColors.gold),
        _Chip(emoji: '🔥', value: '$streak days', color: AppColors.orange),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  final String emoji, value;
  final Color color;
  const _Chip({required this.emoji, required this.value, required this.color});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: AppColors.surface2,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: AppColors.border),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 14)),
        const SizedBox(width: 6),
        Text(value, style: TextStyle(color: color, fontSize: 14, fontWeight: FontWeight.w700)),
      ],
    ),
  );
}

class _CharacterScene extends ConsumerWidget {
  final CharacterData charData;
  const _CharacterScene({required this.charData});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final charType  = ref.watch(characterTypeProvider);
    final outfit    = ref.watch(selectedOutfitProvider);
    final accessory = ref.watch(selectedAccessoryProvider);

    return LayoutBuilder(
      builder: (ctx, constraints) {
        final w = constraints.maxWidth;
        final h = w * (340 / 390);
        const charSize = 200.0;
        final charTop  = (h - charSize) / 2 - 10;
        final charLeft = (w - charSize) / 2;

        return ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: w,
            height: h,
            child: Stack(
              children: [
                CharacterSceneBg(type: charType, width: w, height: h),
                Positioned(
                  top: charTop,
                  left: charLeft,
                  child: GestureDetector(
                    onLongPress: () {
                      HapticFeedback.mediumImpact();
                      showCharacterPicker(context);
                    },
                    child: CharacterDisplay(
                      type:        charType,
                      level:       charData.level,
                      hunger:      charData.happiness,
                      mood:        charData.mood,
                      size:        charSize,
                      outfitId:    outfit,
                      accessoryId: accessory,
                    ),
                  ),
                ),
                // Character picker button (top-right) — works on web & mobile
                Positioned(
                  top: 12, right: 12,
                  child: GestureDetector(
                    onTap: () => showCharacterPicker(context),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.35),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.auto_awesome, color: Colors.white, size: 14),
                          SizedBox(width: 4),
                          Text('Change', style: TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _CharacterInfo extends ConsumerWidget {
  const _CharacterInfo();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    const names = {
      'hana': 'Hana', 'sora': 'Sora', 'tora': 'Tora', 'mizu': 'Mizu', 'kaze': 'Kaze',
      'luna': 'Luna', 'yuki': 'Yuki', 'hoshi': 'Hoshi', 'arco': 'Arco', 'neon': 'Neon',
    };
    const moods = {
      'hana': 'Gentle & Warm', 'sora': 'Free & Clear',
      'tora': 'Bold & Brave',  'mizu': 'Calm & Deep',   'kaze': 'Light & Swift',
      'luna': 'Mystic & Deep', 'yuki': 'Pure & Cool',   'hoshi': 'Bright & Warm',
      'arco': 'Vivid & Free',  'neon': 'Bold & Cyber',
    };
    final t = ref.watch(characterTypeProvider);
    return Column(
      children: [
        Text(names[t] ?? 'Hana',
          style: const TextStyle(color: AppColors.textPrimary, fontSize: 22, fontWeight: FontWeight.w700)),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.favorite_rounded, color: AppColors.success, size: 14),
            const SizedBox(width: 4),
            Text(moods[t] ?? 'Happy & Calm',
              style: const TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          ],
        ),
      ],
    );
  }
}

class _ExpSection extends StatelessWidget {
  final CharacterData charData;
  const _ExpSection({required this.charData});

  static const _thresholds = {1:0, 2:200, 3:500, 4:1000};

  @override
  Widget build(BuildContext context) {
    final lv   = charData.level.clamp(1, 4);
    final next = _thresholds[lv + 1] ?? 2000;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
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
              const Text('EXP Progress',
                style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600)),
              Text('${charData.exp} / $next',
                style: const TextStyle(color: AppColors.textTertiary, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          ExpBar(exp: charData.exp, level: lv),
        ],
      ),
    );
  }
}

class _QuickActions extends ConsumerWidget {
  const _QuickActions();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            _QuickCard(
              emoji: '😊', title: 'Check In', subtitle: 'How are you?',
              color: const Color(0xFF7C5CFC),
              imageUrl: 'https://picsum.photos/seed/zen-checkin-mood/400/300',
              onTap: () async {
                HapticFeedback.lightImpact();
                await ref.read(characterDataProvider.notifier).doCare('checkin');
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('😊 Happiness +25  Calm +10'), duration: Duration(seconds: 2),
                      backgroundColor: Color(0xFF7C5CFC)));
                }
              },
            ),
            _QuickCard(
              emoji: '🧘', title: 'Meditate', subtitle: '5 min session',
              color: const Color(0xFF00B4A0),
              imageUrl: 'https://picsum.photos/seed/misty-calm-lake-02/400/300',
              onTap: () {
                HapticFeedback.lightImpact();
                ref.read(characterDataProvider.notifier).doCare('meditation');
                context.go(AppRoutes.meditation);
              },
            ),
            _QuickCard(
              emoji: '💬', title: 'Talk to Hana', subtitle: 'AI Coach',
              color: const Color(0xFF5C7CFC),
              imageUrl: 'https://picsum.photos/seed/golden-warm-light-04/400/300',
              onTap: () {
                HapticFeedback.lightImpact();
                ref.read(characterDataProvider.notifier).doCare('coach');
                context.go(AppRoutes.coach);
              },
            ),
            _QuickCard(
              emoji: '🌬️', title: 'Breathing', subtitle: 'Boost energy',
              color: const Color(0xFFF4C542),
              imageUrl: 'https://picsum.photos/seed/sunlit-cherry-bloom-10/400/300',
              onTap: () async {
                HapticFeedback.lightImpact();
                await ref.read(characterDataProvider.notifier).doCare('breathing');
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('🌬️ Energy +25  Calm +10'), duration: Duration(seconds: 2),
                      backgroundColor: Color(0xFFE8A020)));
                }
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _ThisWeek extends StatelessWidget {
  const _ThisWeek();

  @override
  Widget build(BuildContext context) {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    final completed = [true, true, true, true, false, false, false];
    const today = 3;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('This Week',
          style: TextStyle(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(7, (i) {
              final isToday = i == today;
              final isDone  = completed[i];
              return Column(
                children: [
                  Text(days[i],
                    style: TextStyle(
                      color: isToday ? AppColors.primary : AppColors.textTertiary,
                      fontSize: 10, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 6),
                  Container(
                    width: 32, height: 32,
                    decoration: BoxDecoration(
                      color: isDone
                          ? AppColors.primary
                          : isToday
                              ? AppColors.primary.withOpacity(0.15)
                              : AppColors.surface3,
                      shape: BoxShape.circle,
                      border: isToday ? Border.all(color: AppColors.primary, width: 2) : null,
                    ),
                    child: isDone ? const Icon(Icons.check_rounded, color: Colors.white, size: 16) : null,
                  ),
                ],
              );
            }),
          ),
        ),
      ],
    );
  }
}

class _QuickCard extends StatelessWidget {
  final String emoji, title, subtitle;
  final Color color;
  final String imageUrl;
  final VoidCallback onTap;

  const _QuickCard({
    required this.emoji, required this.title, required this.subtitle,
    required this.color, required this.imageUrl, required this.onTap,
  });

  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(16),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        splashColor: Colors.white24,
        child: Stack(
          fit: StackFit.expand,
          children: [
          CachedNetworkImage(
            imageUrl: imageUrl, fit: BoxFit.cover,
            placeholder: (_, __) => Container(color: color.withOpacity(0.3)),
            errorWidget: (_, __, ___) => Container(color: color.withOpacity(0.3)),
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter, end: Alignment.bottomCenter,
                colors: [color.withOpacity(0.25), color.withOpacity(0.88)],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 3),
                Text(title, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w700)),
                Text(subtitle, style: const TextStyle(color: Color(0xCCFFFFFF), fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
      ),
    ),
  );
}
