import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/meditation_track.dart';
import '../models/shop_item.dart';
import '../services/auth_service.dart';
import '../services/meditation_service.dart';
import '../services/shop_service.dart';

// ─── Auth ──────────────────────────────────────────────────────────────────

final authProvider = FutureProvider<bool>((ref) async {
  return AuthService.ensureAuth();
});

// ─── User State ────────────────────────────────────────────────────────────

class UserState {
  final int zenCoins;
  final int streak;
  final int exp;
  final int level;

  const UserState({
    this.zenCoins = 1240,
    this.streak = 7,
    this.exp = 420,
    this.level = 3,
  });

  UserState copyWith({int? zenCoins, int? streak, int? exp, int? level}) {
    return UserState(
      zenCoins: zenCoins ?? this.zenCoins,
      streak: streak ?? this.streak,
      exp: exp ?? this.exp,
      level: level ?? this.level,
    );
  }
}

final userStateProvider = StateProvider<UserState>((ref) => const UserState());

// ─── Meditation ────────────────────────────────────────────────────────────

final meditationTracksProvider = FutureProvider<List<MeditationTrack>>((ref) async {
  // Ensure auth first
  await ref.watch(authProvider.future);
  return MeditationService.getTracks(lang: 'en');
});

final meditationCategoryProvider = StateProvider<String>((ref) => 'All');

final filteredTracksProvider = Provider<AsyncValue<List<MeditationTrack>>>((ref) {
  final tracksAsync = ref.watch(meditationTracksProvider);
  final category = ref.watch(meditationCategoryProvider);

  return tracksAsync.whenData((tracks) {
    if (category == 'All') return tracks;
    final typeMap = {
      'Breathing': 'breathing',
      'Guided': 'guided',
      'Nature': 'nature',
      'Body Scan': 'bodyscan',
      'Sleep': 'sleep',
    };
    final typeFilter = typeMap[category];
    if (typeFilter == null) return tracks;
    return tracks.where((t) => t.type == typeFilter).toList();
  });
});

// ─── Shop ──────────────────────────────────────────────────────────────────

final shopItemsProvider = FutureProvider<List<ShopItem>>((ref) async {
  await ref.watch(authProvider.future);
  return ShopService.getItems();
});

final shopCategoryProvider = StateProvider<String>((ref) => 'Skins');

final filteredShopItemsProvider = Provider<AsyncValue<List<ShopItem>>>((ref) {
  final itemsAsync = ref.watch(shopItemsProvider);
  final category = ref.watch(shopCategoryProvider);

  return itemsAsync.whenData((items) {
    switch (category) {
      case 'Skins':
        return items.where((i) => i.type == 'skin' || i.slot == 'skin').toList();
      case 'Hats':
        return items.where((i) => i.slot == 'hat').toList();
      case 'Faces':
        return items.where((i) => i.slot == 'face').toList();
      case 'Pets':
        return items.where((i) => i.slot == 'pet').toList();
      case 'Auras':
        return items.where((i) => i.slot == 'aura').toList();
      default:
        return items;
    }
  });
});
