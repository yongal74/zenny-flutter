import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/models/shop_item.dart';
import '../../core/providers/app_providers.dart';
import '../../shared/widgets/character_display.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  static const _categories = ['Skins', 'Hats', 'Faces', 'Pets', 'Auras'];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final category = ref.watch(shopCategoryProvider);
    final filteredAsync = ref.watch(filteredShopItemsProvider);
    final userState = ref.watch(userStateProvider);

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
                        const Text('Shop',
                            style: TextStyle(
                                color: AppColors.textPrimary,
                                fontSize: 28,
                                fontWeight: FontWeight.w700)),
                        _CoinBadge(coins: userState.zenCoins),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // ── Character preview ──────────────────────────────
                    _CharacterPreview(),
                    const SizedBox(height: 16),

                    // ── Featured banner ────────────────────────────────
                    _FeaturedBanner(),
                    const SizedBox(height: 20),

                    // ── Categories ─────────────────────────────────────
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
                                .read(shopCategoryProvider.notifier)
                                .state = _categories[i],
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 18, vertical: 8),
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
                    const SizedBox(height: 16),

                    Text('All $category',
                        style: const TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 16,
                            fontWeight: FontWeight.w600)),
                    const SizedBox(height: 14),
                  ],
                ),
              ),
            ),

            // ── Items Grid ───────────────────────────────────────────────
            filteredAsync.when(
              loading: () => SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                sliver: SliverGrid(
                  delegate: SliverChildBuilderDelegate(
                    (_, i) => _ItemCardSkeleton(),
                    childCount: 6,
                  ),
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                    childAspectRatio: 0.72,
                  ),
                ),
              ),
              error: (_, __) => SliverToBoxAdapter(
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(40),
                    child: Column(
                      children: [
                        const Icon(Icons.store_rounded,
                            color: AppColors.textTertiary, size: 48),
                        const SizedBox(height: 12),
                        const Text('Could not load items',
                            style: TextStyle(
                                color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                ),
              ),
              data: (items) => items.isEmpty
                  ? SliverToBoxAdapter(
                      child: Center(
                        child: Padding(
                          padding: const EdgeInsets.all(40),
                          child: Text(
                              'No items in this category yet',
                              style: const TextStyle(
                                  color: AppColors.textSecondary)),
                        ),
                      ),
                    )
                  : SliverPadding(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 20),
                      sliver: SliverGrid(
                        delegate: SliverChildBuilderDelegate(
                          (context, i) => _ItemCard(item: items[i]),
                          childCount: items.length,
                        ),
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 10,
                          mainAxisSpacing: 10,
                          childAspectRatio: 0.72,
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
// Coin Badge
// ─────────────────────────────────────────────────────────────────────────────

class _CoinBadge extends StatelessWidget {
  final int coins;
  const _CoinBadge({required this.coins});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.gold.withOpacity(0.4)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        const Text('🪙', style: TextStyle(fontSize: 14)),
        const SizedBox(width: 6),
        Text(
          coins >= 1000
              ? '${(coins / 1000).toStringAsFixed(1)}k'
              : '$coins',
          style: const TextStyle(
              color: AppColors.gold,
              fontSize: 14,
              fontWeight: FontWeight.w700),
        ),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Character Preview
// ─────────────────────────────────────────────────────────────────────────────

class _CharacterPreview extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          const CharacterDisplay(
              type: 'hana', level: 3, hunger: 75, size: 90),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Hana',
                    style: TextStyle(
                        color: AppColors.textPrimary,
                        fontSize: 16,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                const Text('Lv 3 · Sakura Skin',
                    style: TextStyle(
                        color: AppColors.textSecondary, fontSize: 13)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 4,
                  children: const [
                    _EquipBadge(label: 'Flower Crown', emoji: '🌸'),
                    _EquipBadge(label: 'Default Face', emoji: '😊'),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EquipBadge extends StatelessWidget {
  final String label;
  final String emoji;
  const _EquipBadge({required this.label, required this.emoji});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.surface3,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: AppColors.border),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Text(emoji, style: const TextStyle(fontSize: 11)),
        const SizedBox(width: 4),
        Text(label,
            style: const TextStyle(
                color: AppColors.textSecondary, fontSize: 10)),
      ]),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Featured Banner
// ─────────────────────────────────────────────────────────────────────────────

class _FeaturedBanner extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF3D1F8F), Color(0xFF1A3A5C)],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                  decoration: BoxDecoration(
                    color: AppColors.gold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text('LIMITED · LEGENDARY',
                      style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5)),
                ),
                const SizedBox(height: 6),
                const Text('Starlight Skin',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w700)),
                const SizedBox(height: 3),
                Row(children: const [
                  Text('🪙', style: TextStyle(fontSize: 12)),
                  SizedBox(width: 4),
                  Text('500',
                      style: TextStyle(
                          color: AppColors.gold,
                          fontSize: 14,
                          fontWeight: FontWeight.w700)),
                ]),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const Text('⭐', style: TextStyle(fontSize: 44)),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// Item Card
// ─────────────────────────────────────────────────────────────────────────────

class _ItemCard extends ConsumerWidget {
  final ShopItem item;
  const _ItemCard({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: item.equipped
              ? AppColors.primary
              : item.rarityColor.withOpacity(0.3),
          width: item.equipped ? 1.5 : 1,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SizedBox(height: 10),

          // Icon circle
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              gradient: RadialGradient(
                colors: [
                  item.themeColor.withOpacity(0.35),
                  item.themeColor.withOpacity(0.1),
                ],
              ),
              shape: BoxShape.circle,
              border: Border.all(
                  color: item.themeColor.withOpacity(0.4), width: 1.5),
            ),
            child: Center(
              child: Text(item.displayEmoji,
                  style: const TextStyle(fontSize: 26)),
            ),
          ),

          const SizedBox(height: 7),

          // Name
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: Text(item.name,
                style: const TextStyle(
                    color: AppColors.textPrimary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600),
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis),
          ),

          const SizedBox(height: 2),

          // Rarity
          Text(
            item.rarity[0].toUpperCase() + item.rarity.substring(1),
            style: TextStyle(
                color: item.rarityColor,
                fontSize: 9,
                fontWeight: FontWeight.w700),
          ),

          const Spacer(),

          // Action button
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 10),
            child: SizedBox(
              width: double.infinity,
              child: _ActionButton(item: item),
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends ConsumerWidget {
  final ShopItem item;
  const _ActionButton({required this.item});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (item.equipped) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.primary.withOpacity(0.2),
          borderRadius: BorderRadius.circular(8),
          border:
              Border.all(color: AppColors.primary.withOpacity(0.4)),
        ),
        child: const Center(
          child: Text('Equipped',
              style: TextStyle(
                  color: AppColors.primary,
                  fontSize: 10,
                  fontWeight: FontWeight.w700)),
        ),
      );
    }

    if (item.owned) {
      return GestureDetector(
        onTap: () {
          // TODO: equip via ShopService.equip(item.id)
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 5),
          decoration: BoxDecoration(
            color: AppColors.success.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
                color: AppColors.success.withOpacity(0.4)),
          ),
          child: const Center(
            child: Text('Equip',
                style: TextStyle(
                    color: AppColors.success,
                    fontSize: 10,
                    fontWeight: FontWeight.w700)),
          ),
        ),
      );
    }

    if (!item.canBuy) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          color: AppColors.surface3,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            'Lv ${item.levelRequired}',
            style: const TextStyle(
                color: AppColors.textTertiary,
                fontSize: 10,
                fontWeight: FontWeight.w700),
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: () {
        // TODO: purchase via ShopService.purchase(item.id)
      },
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 5),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppColors.primary, Color(0xFF5A3FC0)],
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🪙', style: TextStyle(fontSize: 10)),
              const SizedBox(width: 3),
              Text('${item.price}',
                  style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.w700)),
            ],
          ),
        ),
      ),
    );
  }
}

class _ItemCardSkeleton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.border),
      ),
    );
  }
}
