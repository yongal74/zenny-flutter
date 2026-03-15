import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/theme/app_colors.dart';
import '../../core/models/shop_item.dart';
import '../../core/providers/app_providers.dart';
import '../../shared/widgets/character_display.dart';
import '../../shared/widgets/outfit_painter.dart';
import '../../core/providers/character_provider.dart';
import '../../core/providers/coin_provider.dart';

class ShopScreen extends ConsumerWidget {
  const ShopScreen({super.key});

  static const _categories = ['Outfits', 'Accessories', 'Skins', 'Hats', 'Pets', 'Auras'];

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
                        Consumer(builder: (_, ref, __) {
                          final coins = ref.watch(userDataProvider).whenOrNull(data: (d) => d.zenCoins) ?? 0;
                          return _CoinBadge(coins: coins);
                        }),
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
            if (category == 'Outfits')
              const _OutfitGrid()
            else if (category == 'Accessories')
              const _AccessoryGrid()
            else
              filteredAsync.when(
                loading: () => SliverPadding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  sliver: SliverGrid(
                    delegate: SliverChildBuilderDelegate(
                      (_, i) => _ItemCardSkeleton(),
                      childCount: 6,
                    ),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.72,
                    ),
                  ),
                ),
                error: (_, __) => const SliverToBoxAdapter(
                  child: Center(child: Padding(
                    padding: EdgeInsets.all(40),
                    child: Column(children: [
                      Icon(Icons.store_rounded, color: AppColors.textTertiary, size: 48),
                      SizedBox(height: 12),
                      Text('Could not load items', style: TextStyle(color: AppColors.textSecondary)),
                    ]),
                  )),
                ),
                data: (items) => items.isEmpty
                    ? const SliverToBoxAdapter(
                        child: Center(child: Padding(
                          padding: EdgeInsets.all(40),
                          child: Text('No items in this category yet', style: TextStyle(color: AppColors.textSecondary)),
                        )),
                      )
                    : SliverPadding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, i) => _ItemCard(item: items[i]),
                            childCount: items.length,
                          ),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.72,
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
              type: 'hana', level: 1, hunger: 80, size: 90),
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

// ─── Outfit Grid ─────────────────────────────────────────────────────────────

class _OutfitGrid extends ConsumerWidget {
  const _OutfitGrid();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedOutfitProvider);
    final owned    = ref.watch(ownedOutfitsProvider);
    final coins    = ref.watch(userDataProvider).whenOrNull(data: (d) => d.zenCoins) ?? 0;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((ctx, i) {
          final o = kOutfits[i];
          final isSel    = selected == o.id;
          final isOwned  = owned.contains(o.id);
          final price    = kOutfitPrices[o.id] ?? 0;
          final canAfford = coins >= price;
          return GestureDetector(
            onTap: () {
              if (isOwned) {
                ref.read(selectedOutfitProvider.notifier).select(isSel ? null : o.id);
              } else {
                _showPurchaseDialog(context, ref,
                  name: o.name, emoji: o.emoji, price: price,
                  canAfford: canAfford, coins: coins,
                  onBuy: () {
                    ref.read(ownedOutfitsProvider.notifier).add(o.id);
                    ref.read(userDataProvider.notifier).spendCoins(price);
                    ref.read(selectedOutfitProvider.notifier).select(o.id);
                  });
              }
            },
            child: _ItemTile(
              preview: OutfitAura(outfitId: o.id, size: 60),
              name: o.name, color: o.colors[0],
              isSelected: isSel, isOwned: isOwned,
              price: price, canAfford: canAfford,
            ),
          );
        }, childCount: kOutfits.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.68),
      ),
    );
  }
}

// ─── Accessory Grid ───────────────────────────────────────────────────────────

class _AccessoryGrid extends ConsumerWidget {
  const _AccessoryGrid();
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected = ref.watch(selectedAccessoryProvider);
    final owned    = ref.watch(ownedAccessoriesProvider);
    final coins    = ref.watch(userDataProvider).whenOrNull(data: (d) => d.zenCoins) ?? 0;

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      sliver: SliverGrid(
        delegate: SliverChildBuilderDelegate((ctx, i) {
          final a = kAccessories[i];
          final isSel    = selected == a.id;
          final isOwned  = owned.contains(a.id);
          final price    = kAccessoryPrices[a.id] ?? 0;
          final canAfford = coins >= price;
          return GestureDetector(
            onTap: () {
              if (isOwned) {
                ref.read(selectedAccessoryProvider.notifier).select(isSel ? null : a.id);
              } else {
                _showPurchaseDialog(context, ref,
                  name: a.name, emoji: a.emoji, price: price,
                  canAfford: canAfford, coins: coins,
                  onBuy: () {
                    ref.read(ownedAccessoriesProvider.notifier).add(a.id);
                    ref.read(userDataProvider.notifier).spendCoins(price);
                    ref.read(selectedAccessoryProvider.notifier).select(a.id);
                  });
              }
            },
            child: _ItemTile(
              preview: Container(
                width: 56, height: 56,
                decoration: BoxDecoration(shape: BoxShape.circle,
                  color: a.color.withOpacity(0.15),
                  border: Border.all(color: a.color.withOpacity(0.4))),
                child: Center(child: Text(a.emoji, style: const TextStyle(fontSize: 26))),
              ),
              name: a.name, color: a.color,
              isSelected: isSel, isOwned: isOwned,
              price: price, canAfford: canAfford,
            ),
          );
        }, childCount: kAccessories.length),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3, crossAxisSpacing: 10, mainAxisSpacing: 10, childAspectRatio: 0.68),
      ),
    );
  }
}

// ─── Shared Item Tile ─────────────────────────────────────────────────────────

class _ItemTile extends StatelessWidget {
  final Widget preview;
  final String name;
  final Color color;
  final bool isSelected, isOwned, canAfford;
  final int price;
  const _ItemTile({required this.preview, required this.name, required this.color,
    required this.isSelected, required this.isOwned, required this.price, required this.canAfford});

  @override
  Widget build(BuildContext context) {
    final isFree = price == 0;
    return Container(
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.15) : AppColors.surface2,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isSelected ? color : AppColors.border, width: isSelected ? 2 : 1),
      ),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
        SizedBox(width: 60, height: 60, child: preview),
        const SizedBox(height: 6),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          child: Text(name, style: TextStyle(
            color: isSelected ? color : AppColors.textPrimary, fontSize: 10, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center, maxLines: 2, overflow: TextOverflow.ellipsis),
        ),
        const SizedBox(height: 5),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: isOwned
              ? (isSelected ? color.withOpacity(0.2) : AppColors.surface3)
              : (canAfford ? AppColors.primary.withOpacity(0.12) : AppColors.surface3),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isOwned
              ? (isSelected ? color.withOpacity(0.5) : AppColors.border)
              : (canAfford ? AppColors.primary.withOpacity(0.4) : AppColors.border)),
          ),
          child: isOwned
            ? Text(isSelected ? 'Equipped' : 'Equip',
                style: TextStyle(color: isSelected ? color : AppColors.textSecondary,
                  fontSize: 10, fontWeight: FontWeight.w700))
            : isFree
              ? const Text('FREE', style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.w800))
              : Row(mainAxisSize: MainAxisSize.min, children: [
                  const Text('🪙', style: TextStyle(fontSize: 9)),
                  const SizedBox(width: 2),
                  Text('$price', style: TextStyle(
                    color: canAfford ? AppColors.primary : AppColors.textTertiary,
                    fontSize: 10, fontWeight: FontWeight.w700)),
                ]),
        ),
      ]),
    );
  }
}

// ─── Purchase Dialog ──────────────────────────────────────────────────────────

void _showPurchaseDialog(BuildContext context, WidgetRef ref, {
  required String name, required String emoji, required int price,
  required bool canAfford, required int coins, required VoidCallback onBuy,
}) {
  showDialog(
    context: context,
    builder: (_) => AlertDialog(
      backgroundColor: const Color(0xFF161B2E),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: Text('$emoji $name', style: const TextStyle(color: AppColors.textPrimary, fontSize: 16)),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        if (!canAfford)
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(color: AppColors.danger.withOpacity(0.1),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: AppColors.danger.withOpacity(0.3))),
            child: Row(children: [
              const Icon(Icons.info_outline, color: AppColors.danger, size: 16),
              const SizedBox(width: 8),
              Text('Not enough coins! ($coins / $price)',
                style: const TextStyle(color: AppColors.danger, fontSize: 12)),
            ]),
          )
        else
          Text('Purchase for 🪙 $price Zen Coins?',
            style: const TextStyle(color: AppColors.textSecondary, fontSize: 14)),
        const SizedBox(height: 8),
        Text('Balance: 🪙 $coins', style: const TextStyle(color: AppColors.gold, fontSize: 12)),
      ]),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context),
          child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary))),
        if (canAfford)
          ElevatedButton(
            onPressed: () { Navigator.pop(context); onBuy(); },
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.primary,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: const Text('Buy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
          )
        else
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: AppColors.gold.withOpacity(0.15),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))),
            child: const Text('🪙 Get Coins', style: TextStyle(color: AppColors.gold, fontWeight: FontWeight.w700)),
          ),
      ],
    ),
  );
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
