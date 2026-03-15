import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../core/providers/character_provider.dart';
import '../../core/providers/coin_provider.dart';
import '../../core/theme/app_colors.dart';
import 'outfit_painter.dart';

const _kCharacters = [
  {'id': 'hana',  'name': 'Hana',  'emoji': '🌸', 'desc': 'Gentle & Warm'},
  {'id': 'sora',  'name': 'Sora',  'emoji': '☁️', 'desc': 'Free & Clear'},
  {'id': 'tora',  'name': 'Tora',  'emoji': '🔥', 'desc': 'Bold & Brave'},
  {'id': 'mizu',  'name': 'Mizu',  'emoji': '💧', 'desc': 'Calm & Deep'},
  {'id': 'kaze',  'name': 'Kaze',  'emoji': '🍃', 'desc': 'Light & Swift'},
  {'id': 'luna',  'name': 'Luna',  'emoji': '🌙', 'desc': 'Mystic & Deep'},
  {'id': 'yuki',  'name': 'Yuki',  'emoji': '❄️', 'desc': 'Pure & Cool'},
  {'id': 'hoshi', 'name': 'Hoshi', 'emoji': '⭐', 'desc': 'Bright & Warm'},
  {'id': 'arco',  'name': 'Arco',  'emoji': '🌈', 'desc': 'Vivid & Free'},
  {'id': 'neon',  'name': 'Neon',  'emoji': '⚡', 'desc': 'Bold & Cyber'},
];

void showCharacterPicker(BuildContext context) {
  showModalBottomSheet(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (_) => const _CharacterPickerSheet(),
  );
}

class _CharacterPickerSheet extends ConsumerWidget {
  const _CharacterPickerSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final selected      = ref.watch(characterTypeProvider);
    final owned         = ref.watch(ownedCharactersProvider);
    final outfit        = ref.watch(selectedOutfitProvider);
    final accessory     = ref.watch(selectedAccessoryProvider);
    final userDataAsync = ref.watch(userDataProvider);
    final coins         = userDataAsync.valueOrNull?.zenCoins ?? 0;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0F1320),
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle
          Container(width: 40, height: 4,
            decoration: BoxDecoration(color: AppColors.border, borderRadius: BorderRadius.circular(2))),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('Characters',
                style: TextStyle(color: AppColors.textPrimary, fontSize: 18, fontWeight: FontWeight.w700)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.surface2,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Text('🪙', style: TextStyle(fontSize: 13)),
                    const SizedBox(width: 4),
                    Text('$coins', style: const TextStyle(
                        color: AppColors.gold, fontSize: 13, fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('2 FREE · 8 unlockable with 🪙',
              style: TextStyle(color: AppColors.textTertiary, fontSize: 11)),
          ),
          const SizedBox(height: 14),

          // Character grid (2 rows via Wrap)
          SizedBox(
            height: 280,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
                childAspectRatio: 0.72,
              ),
              itemCount: _kCharacters.length,
              itemBuilder: (ctx, i) {
                final c       = _kCharacters[i];
                final id      = c['id']!;
                final isOwned = owned.contains(id);
                final price   = kCharacterPrices[id] ?? 0;
                final isSel   = id == selected;

                return GestureDetector(
                  onTap: () async {
                    if (isOwned) {
                      ref.read(characterTypeProvider.notifier).select(id);
                      Navigator.pop(context);
                    } else {
                      // Buy dialog
                      final ok = await _showBuyDialog(context, c['name']!, price, coins);
                      if (ok == true) {
                        ref.read(userDataProvider.notifier).spendCoins(price);
                        await ref.read(ownedCharactersProvider.notifier).add(id);
                        ref.read(characterTypeProvider.notifier).select(id);
                        if (context.mounted) Navigator.pop(context);
                      }
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    decoration: BoxDecoration(
                      color: isSel
                          ? AppColors.primary.withOpacity(0.15)
                          : AppColors.surface2,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: isSel ? AppColors.primary : AppColors.border,
                        width: isSel ? 2 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Stack(
                          alignment: Alignment.center,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(24),
                              child: ColorFiltered(
                                colorFilter: isOwned
                                    ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply)
                                    : const ColorFilter.matrix([
                                        0.3, 0.3, 0.3, 0, 0,
                                        0.3, 0.3, 0.3, 0, 0,
                                        0.3, 0.3, 0.3, 0, 0,
                                        0,   0,   0,   1, 0,
                                      ]),
                                child: Image.asset(
                                  'assets/characters/${_baseId(id)}/stage_1.jpg',
                                  width: 52, height: 52, fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) =>
                                      Text(c['emoji']!, style: const TextStyle(fontSize: 30)),
                                ),
                              ),
                            ),
                            if (!isOwned)
                              Container(
                                width: 52, height: 52,
                                decoration: BoxDecoration(
                                  color: Colors.black.withOpacity(0.45),
                                  borderRadius: BorderRadius.circular(24),
                                ),
                                child: const Icon(Icons.lock_rounded, color: Colors.white70, size: 20),
                              ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Text(c['name']!,
                          style: TextStyle(
                            color: isSel ? AppColors.primary : AppColors.textPrimary,
                            fontSize: 11, fontWeight: FontWeight.w700),
                          maxLines: 1, overflow: TextOverflow.ellipsis),
                        if (!isOwned)
                          Text('🪙$price',
                            style: const TextStyle(color: AppColors.gold, fontSize: 10))
                        else if (price == 0)
                          const Text('FREE',
                            style: TextStyle(color: AppColors.success, fontSize: 10, fontWeight: FontWeight.w600))
                        else
                          const Text('Owned',
                            style: TextStyle(color: AppColors.textTertiary, fontSize: 10)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Outfits', style: TextStyle(
                color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kOutfits.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (ctx, i) {
                if (i == 0) {
                  final isNone = outfit == null;
                  return GestureDetector(
                    onTap: () => ref.read(selectedOutfitProvider.notifier).select(null),
                    child: _ItemChip(label: 'None', emoji: '✕', isSelected: isNone, color: AppColors.textTertiary),
                  );
                }
                final o = kOutfits[i - 1];
                final isSel = outfit == o.id;
                return GestureDetector(
                  onTap: () => ref.read(selectedOutfitProvider.notifier).select(isSel ? null : o.id),
                  child: _ItemChip(label: o.name, emoji: o.emoji, isSelected: isSel, color: o.colors[0]),
                );
              },
            ),
          ),

          const SizedBox(height: 20),
          const Align(
            alignment: Alignment.centerLeft,
            child: Text('Accessories', style: TextStyle(
                color: AppColors.textPrimary, fontSize: 16, fontWeight: FontWeight.w700)),
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: kAccessories.length + 1,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (ctx, i) {
                if (i == 0) {
                  final isNone = accessory == null;
                  return GestureDetector(
                    onTap: () => ref.read(selectedAccessoryProvider.notifier).select(null),
                    child: _ItemChip(label: 'None', emoji: '✕', isSelected: isNone, color: AppColors.textTertiary),
                  );
                }
                final a = kAccessories[i - 1];
                final isSel = accessory == a.id;
                return GestureDetector(
                  onTap: () => ref.read(selectedAccessoryProvider.notifier).select(isSel ? null : a.id),
                  child: _ItemChip(label: a.name, emoji: a.emoji, isSelected: isSel, color: a.color),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Extended types map to base character image
  String _baseId(String id) {
    const map = {'luna': 'mizu', 'yuki': 'sora', 'hoshi': 'hana', 'arco': 'kaze', 'neon': 'tora'};
    return map[id] ?? id;
  }

  Future<bool?> _showBuyDialog(
      BuildContext context, String name, int price, int coins) {
    final canAfford = coins >= price;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F1320),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Unlock $name',
          style: const TextStyle(color: AppColors.textPrimary, fontWeight: FontWeight.w700)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text('Cost: 🪙$price Zen Coins',
              style: const TextStyle(color: AppColors.gold, fontSize: 16, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            Text('Your balance: 🪙$coins',
              style: TextStyle(
                color: canAfford ? AppColors.textSecondary : AppColors.danger,
                fontSize: 13)),
            if (!canAfford) ...[
              const SizedBox(height: 8),
              const Text('Not enough coins! Complete daily activities to earn more.',
                style: TextStyle(color: AppColors.textTertiary, fontSize: 12),
                textAlign: TextAlign.center),
            ],
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: AppColors.textSecondary)),
          ),
          if (canAfford)
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text('Buy for 🪙$price'),
            ),
        ],
      ),
    );
  }
}

class _ItemChip extends StatelessWidget {
  final String label, emoji;
  final bool isSelected;
  final Color color;
  const _ItemChip({required this.label, required this.emoji, required this.isSelected, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 80,
      decoration: BoxDecoration(
        color: isSelected ? color.withOpacity(0.18) : AppColors.surface2,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isSelected ? color : AppColors.border, width: isSelected ? 2 : 1),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 24)),
          const SizedBox(height: 4),
          Text(label,
            style: TextStyle(color: isSelected ? color : AppColors.textSecondary,
                fontSize: 10, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    );
  }
}
