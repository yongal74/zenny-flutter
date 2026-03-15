import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/router/app_router.dart';
import '../../shared/widgets/character_display.dart';
import '../../shared/widgets/background_svg_data.dart';
import '../../shared/widgets/exp_bar.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // Header (padded)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildHeader(),
                  ],
                ),
              ),
            ),
            // Character + Background (full-width)
            SliverToBoxAdapter(
              child: Column(
                children: [
                  const SizedBox(height: 12),
                  _buildCharacterScene(),
                  const SizedBox(height: 6),
                  _buildCharacterInfo(),
                ],
              ),
            ),
            // Rest of content (padded)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),
                    _buildExpSection(),
                    const SizedBox(height: 12),
                    _buildHungerSection(),
                    const SizedBox(height: 24),
                    _buildQuickActions(context),
                    const SizedBox(height: 24),
                    _buildThisWeek(),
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

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        // Zen Coins
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('🪙', style: TextStyle(fontSize: 14)),
              SizedBox(width: 6),
              Text('1,240', style: TextStyle(color: AppColors.gold, fontSize: 14, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
        // Streak
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: const [
              Text('🔥', style: TextStyle(fontSize: 14)),
              SizedBox(width: 6),
              Text('7 days', style: TextStyle(color: AppColors.orange, fontSize: 14, fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ],
    );
  }

  // Full-width character scene: background SVG + character on platform
  Widget _buildCharacterScene() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        // Background aspect ratio: 390 × 320
        final h = w * (320 / 390);
        // Character sits on the platform — center X, ~55% from top
        const charSize = 180.0;
        final charTop = h * 0.28;
        final charLeft = (w - charSize) / 2;

        return ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: SizedBox(
            width: w,
            height: h,
            child: Stack(
              children: [
                // Background scene
                SvgPicture.string(
                  BackgroundSvgData.getTimeBackground(),
                  width: w,
                  height: h,
                  fit: BoxFit.fill,
                ),
                // Subtle vignette overlay for depth
                Container(
                  decoration: BoxDecoration(
                    gradient: RadialGradient(
                      center: Alignment.center,
                      radius: 1.2,
                      colors: [
                        Colors.transparent,
                        Colors.black.withOpacity(0.15),
                      ],
                    ),
                  ),
                ),
                // Character on platform
                Positioned(
                  top: charTop,
                  left: charLeft,
                  child: const CharacterDisplay(
                    type: 'hana',
                    level: 3,
                    hunger: 75,
                    size: charSize,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildCharacterInfo() {
    return Column(
      children: [
        const Text(
          'Hana',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 4),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.favorite_rounded, color: AppColors.success, size: 14),
            const SizedBox(width: 4),
            const Text(
              'Happy & Calm',
              style: TextStyle(color: AppColors.textSecondary, fontSize: 13),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildExpSection() {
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
            children: const [
              Text('EXP Progress', style: TextStyle(color: AppColors.textSecondary, fontSize: 12, fontWeight: FontWeight.w600)),
              Text('420 / 500', style: TextStyle(color: AppColors.textTertiary, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 8),
          const ExpBar(exp: 420, level: 3),
        ],
      ),
    );
  }

  Widget _buildHungerSection() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const Text('🍃', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 10),
          const Text('Hunger', style: TextStyle(color: AppColors.textSecondary, fontSize: 13)),
          const SizedBox(width: 12),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: const LinearProgressIndicator(
                value: 0.75,
                backgroundColor: AppColors.surface3,
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.gold),
                minHeight: 6,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.accent.withOpacity(0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.accent.withOpacity(0.4)),
            ),
            child: const Text('Feed +5🪙', style: TextStyle(color: AppColors.accent, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickActions(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Quick Actions', style: TextStyle(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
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
              emoji: '😊',
              title: 'Check In',
              subtitle: 'How are you?',
              color: const Color(0xFF7C5CFC),
              imageUrl: 'https://picsum.photos/seed/zen-checkin-mood/400/300',
              onTap: () {},
            ),
            _QuickCard(
              emoji: '🧘',
              title: 'Meditate',
              subtitle: '5 min session',
              color: const Color(0xFF00B4A0),
              imageUrl: 'https://picsum.photos/seed/misty-calm-lake-02/400/300',
              onTap: () => context.go(AppRoutes.meditation),
            ),
            _QuickCard(
              emoji: '💬',
              title: 'Talk to Hana',
              subtitle: 'AI Coach',
              color: const Color(0xFF5C7CFC),
              imageUrl: 'https://picsum.photos/seed/golden-warm-light-04/400/300',
              onTap: () => context.go(AppRoutes.coach),
            ),
            _QuickCard(
              emoji: '⚡',
              title: 'Daily Quests',
              subtitle: '4/5 done',
              color: const Color(0xFFF4C542),
              imageUrl: 'https://picsum.photos/seed/sunlit-cherry-bloom-10/400/300',
              onTap: () => context.go(AppRoutes.quest),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildThisWeek() {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    final completed = [true, true, true, true, false, false, false];
    final today = 3; // THU

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('This Week', style: TextStyle(color: AppColors.textPrimary, fontSize: 17, fontWeight: FontWeight.w700)),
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
              final isDone = completed[i];
              return Column(
                children: [
                  Text(
                    days[i],
                    style: TextStyle(
                      color: isToday ? AppColors.primary : AppColors.textTertiary,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 32,
                    height: 32,
                    decoration: BoxDecoration(
                      color: isDone
                          ? AppColors.primary
                          : isToday
                              ? AppColors.primary.withOpacity(0.15)
                              : AppColors.surface3,
                      shape: BoxShape.circle,
                      border: isToday ? Border.all(color: AppColors.primary, width: 2) : null,
                    ),
                    child: isDone
                        ? const Icon(Icons.check_rounded, color: Colors.white, size: 16)
                        : null,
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
  final String emoji;
  final String title;
  final String subtitle;
  final Color color;
  final String imageUrl;
  final VoidCallback onTap;

  const _QuickCard({
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.imageUrl,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Stack(
          fit: StackFit.expand,
          children: [
            CachedNetworkImage(
              imageUrl: imageUrl,
              fit: BoxFit.cover,
              placeholder: (_, __) =>
                  Container(color: color.withOpacity(0.3)),
              errorWidget: (_, __, ___) =>
                  Container(color: color.withOpacity(0.3)),
            ),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    color.withOpacity(0.25),
                    color.withOpacity(0.88)
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(emoji,
                      style: const TextStyle(fontSize: 22)),
                  const SizedBox(height: 3),
                  Text(title,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700)),
                  Text(subtitle,
                      style: const TextStyle(
                          color: Color(0xCCFFFFFF), fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
