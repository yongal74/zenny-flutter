import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../../core/models/meditation_track.dart';
import '../../core/providers/app_providers.dart';
import 'player_screen.dart';

class MeditationScreen extends ConsumerStatefulWidget {
  const MeditationScreen({super.key});

  @override
  ConsumerState<MeditationScreen> createState() => _MeditationScreenState();
}

class _MeditationScreenState extends ConsumerState<MeditationScreen> {
  static const _categories = ['All', 'Breathing', 'Guided', 'Nature', 'Body Scan'];

  @override
  Widget build(BuildContext context) {
    final tracksAsync = ref.watch(filteredTracksProvider);
    final category = ref.watch(meditationCategoryProvider);

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Meditate',
                            style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 28,
                                fontWeight: FontWeight.w700)),
                        _SearchButton(),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ── For You label ──────────────────────────────────
                    Row(children: const [
                      Icon(Icons.auto_awesome_rounded,
                          color: AppColors.accent, size: 15),
                      SizedBox(width: 6),
                      Text('For You',
                          style: TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.3)),
                    ]),
                    const SizedBox(height: 14),

                    // ── Featured 2×2 grid ──────────────────────────────
                    tracksAsync.when(
                      loading: () => _FeaturedGridSkeleton(),
                      error: (_, __) => _FeaturedGridFallback(),
                      data: (tracks) => _FeaturedGrid(
                          tracks: tracks.take(4).toList()),
                    ),
                    const SizedBox(height: 24),

                    // ── Category chips ─────────────────────────────────
                    SizedBox(
                      height: 36,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _categories.length,
                        separatorBuilder: (_, __) =>
                            const SizedBox(width: 8),
                        itemBuilder: (context, i) {
                          final sel = category == _categories[i];
                          return GestureDetector(
                            onTap: () => ref
                                .read(meditationCategoryProvider.notifier)
                                .state = _categories[i],
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 16, vertical: 8),
                              decoration: BoxDecoration(
                                color: sel
                                    ? AppColors.primary
                                    : AppColors.surface2,
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                    color: sel
                                        ? AppColors.primary
                                        : AppColors.border),
                              ),
                              child: Text(_categories[i],
                                  style: TextStyle(
                                      color: sel
                                          ? Colors.white
                                          : AppColors.textSecondary,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600)),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),

            // ── Track list ───────────────────────────────────────────────
            tracksAsync.when(
              loading: () => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => const _TrackCardSkeleton(),
                    childCount: 5,
                  ),
                ),
              ),
              error: (e, _) => SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Text('Could not load tracks',
                        style: const TextStyle(
                            color: AppColors.textSecondary)),
                  ),
                ),
              ),
              data: (tracks) => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (context, i) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _TrackListCard(track: tracks[i]),
                    ),
                    childCount: tracks.length,
                  ),
                ),
              ),
            ),

            const SliverToBoxAdapter(child: SizedBox(height: 100)),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Search Button
// ─────────────────────────────────────────────────────────────────────────────

class _SearchButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: const Icon(Icons.search_rounded,
          color: AppColors.textSecondary, size: 20),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Featured 2×2 Grid
// ─────────────────────────────────────────────────────────────────────────────

class _FeaturedGrid extends StatelessWidget {
  final List<MeditationTrack> tracks;
  const _FeaturedGrid({required this.tracks});

  @override
  Widget build(BuildContext context) {
    if (tracks.isEmpty) return _FeaturedGridFallback();
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.05,
      children: tracks.map((t) => _FeaturedCard(track: t)).toList(),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final MeditationTrack track;
  const _FeaturedCard({required this.track});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MeditationPlayerScreen(track: track),
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(18),
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Background image
            track.imageUrl.isNotEmpty
                ? CachedNetworkImage(
                    imageUrl: track.imageUrl,
                    fit: BoxFit.cover,
                    placeholder: (_, __) => Container(color: AppColors.surface3),
                    errorWidget: (_, __, ___) =>
                        _TypeGradient(type: track.type),
                  )
                : _TypeGradient(type: track.type),

            // Gradient overlay
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0xDD000000)],
                  stops: [0.3, 1.0],
                ),
              ),
            ),

            // Content
            Positioned(
              left: 12,
              bottom: 12,
              right: 12,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(track.typeLabel,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.5)),
                  ),
                  const SizedBox(height: 5),
                  Text(track.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w700,
                          height: 1.2)),
                  const SizedBox(height: 2),
                  Text(track.formattedDuration,
                      style: const TextStyle(
                          color: Color(0xCCFFFFFF), fontSize: 11)),
                ],
              ),
            ),

            // Play indicator
            Positioned(
              top: 10,
              right: 10,
              child: Container(
                width: 30,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.2),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: Colors.white.withOpacity(0.4), width: 1),
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    color: Colors.white, size: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Track List Card
// ─────────────────────────────────────────────────────────────────────────────

class _TrackListCard extends StatelessWidget {
  final MeditationTrack track;
  const _TrackListCard({required this.track});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => MeditationPlayerScreen(track: track),
        ),
      ),
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
        clipBehavior: Clip.hardEdge,
        child: Row(
          children: [
            // Thumbnail
            SizedBox(
              width: 76,
              height: 76,
              child: track.imageUrl.isNotEmpty
                  ? CachedNetworkImage(
                      imageUrl: track.imageUrl,
                      fit: BoxFit.cover,
                      placeholder: (_, __) =>
                          Container(color: AppColors.surface3),
                      errorWidget: (_, __, ___) =>
                          _TypeGradient(type: track.type),
                    )
                  : _TypeGradient(type: track.type),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(track.title,
                      style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 3),
                  Text(track.subtitle,
                      style: const TextStyle(
                          color: AppColors.textSecondary, fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: AppColors.primary.withOpacity(0.4)),
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    color: AppColors.primary, size: 22),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Helpers
// ─────────────────────────────────────────────────────────────────────────────

class _TypeGradient extends StatelessWidget {
  final String type;
  const _TypeGradient({required this.type});

  static const _gradients = {
    'breathing': [Color(0xFF1A3A5C), Color(0xFF0F2040)],
    'guided': [Color(0xFF2D1A5C), Color(0xFF1A0F40)],
    'nature': [Color(0xFF1A3A2D), Color(0xFF0F2018)],
    'bodyscan': [Color(0xFF2D2A1A), Color(0xFF1A180F)],
    'sleep': [Color(0xFF1A1A3A), Color(0xFF0F0F28)],
  };

  @override
  Widget build(BuildContext context) {
    final colors = _gradients[type] ??
        [const Color(0xFF1E1E2E), const Color(0xFF141428)];
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: colors,
        ),
      ),
    );
  }
}

class _FeaturedGridSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.05,
      children: List.generate(
        4,
        (_) => Container(
          decoration: BoxDecoration(
            color: AppColors.surface2,
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }
}

class _FeaturedGridFallback extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    const fallback = [
      ('Ocean Breathing', 'breathing'),
      ('Forest Rain', 'nature'),
      ('Guided Calm', 'guided'),
      ('Body Scan', 'bodyscan'),
    ];
    return GridView.count(
      crossAxisCount: 2,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisSpacing: 12,
      mainAxisSpacing: 12,
      childAspectRatio: 1.05,
      children: fallback
          .map((t) => ClipRRect(
                borderRadius: BorderRadius.circular(18),
                child: Stack(fit: StackFit.expand, children: [
                  _TypeGradient(type: t.$2),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    right: 12,
                    child: Text(t.$1,
                        style: const TextStyle(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w700)),
                  ),
                ]),
              ))
          .toList(),
    );
  }
}

class _TrackCardSkeleton extends StatelessWidget {
  const _TrackCardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        height: 76,
        decoration: BoxDecoration(
          color: AppColors.surface2,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppColors.border),
        ),
      ),
    );
  }
}
