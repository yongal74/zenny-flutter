import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/api_client.dart';

// ─── Real user data from API ──────────────────────────────────────────────────

class UserData {
  final int zenCoins;
  final int streak;
  final int level;
  final int exp;
  const UserData({this.zenCoins = 0, this.streak = 0, this.level = 1, this.exp = 0});
  UserData copyWith({int? zenCoins, int? streak, int? level, int? exp}) =>
    UserData(zenCoins: zenCoins ?? this.zenCoins, streak: streak ?? this.streak,
              level: level ?? this.level, exp: exp ?? this.exp);
}

final userDataProvider = StateNotifierProvider<UserDataNotifier, AsyncValue<UserData>>((ref) {
  return UserDataNotifier();
});

class UserDataNotifier extends StateNotifier<AsyncValue<UserData>> {
  UserDataNotifier() : super(const AsyncValue.loading()) { fetch(); }

  Future<void> fetch() async {
    try {
      final res = await ApiClient.instance.get('/auth/me');
      final m = res.data as Map<String, dynamic>;
      state = AsyncValue.data(UserData(
        zenCoins: m['zenCoins'] as int? ?? 0,
        streak:   m['streak']   as int? ?? 0,
        level:    1, exp: 0,
      ));
    } catch (e) {
      if (state is! AsyncData) state = AsyncValue.data(const UserData());
    }
  }

  void addCoins(int amount) {
    state.whenData((d) => state = AsyncValue.data(d.copyWith(zenCoins: d.zenCoins + amount)));
  }

  void spendCoins(int amount) {
    state.whenData((d) => state = AsyncValue.data(d.copyWith(zenCoins: d.zenCoins - amount)));
  }
}

// ─── Character Stats from API ─────────────────────────────────────────────────

class CharacterData {
  final double stability;
  final double innerEnergy;
  final double vitality;
  final double happiness;
  final String mood;
  final int level;
  final int exp;
  final String growthPath;

  const CharacterData({
    this.stability   = 80,
    this.innerEnergy = 80,
    this.vitality    = 80,
    this.happiness   = 80,
    this.mood        = 'happy',
    this.level       = 1,
    this.exp         = 0,
    this.growthPath  = 'balanced',
  });

  CharacterData copyWith({
    double? stability, double? innerEnergy, double? vitality, double? happiness,
    String? mood, int? level, int? exp, String? growthPath,
  }) => CharacterData(
    stability:   stability   ?? this.stability,
    innerEnergy: innerEnergy ?? this.innerEnergy,
    vitality:    vitality    ?? this.vitality,
    happiness:   happiness   ?? this.happiness,
    mood:        mood        ?? this.mood,
    level:       level       ?? this.level,
    exp:         exp         ?? this.exp,
    growthPath:  growthPath  ?? this.growthPath,
  );
}

final characterDataProvider = StateNotifierProvider<CharacterDataNotifier, AsyncValue<CharacterData>>((ref) {
  return CharacterDataNotifier();
});

class CharacterDataNotifier extends StateNotifier<AsyncValue<CharacterData>> {
  CharacterDataNotifier() : super(const AsyncValue.loading()) { fetch(); }

  Future<void> fetch() async {
    try {
      final res = await ApiClient.instance.get('/character');
      final m = res.data as Map<String, dynamic>;
      final stateMap = m['state'] as Map<String, dynamic>? ?? {};
      state = AsyncValue.data(CharacterData(
        stability:   (m['stability']   as num?)?.toDouble() ?? 80,
        innerEnergy: (m['innerEnergy'] as num?)?.toDouble() ?? 80,
        vitality:    (m['vitality']    as num?)?.toDouble() ?? 80,
        happiness:   (m['happiness']   as num?)?.toDouble() ?? 80,
        mood:        stateMap['mood']  as String? ?? 'happy',
        level:       m['level']        as int?    ?? 1,
        exp:         m['exp']          as int?    ?? 0,
        growthPath:  m['growthPath']   as String? ?? 'balanced',
      ));
    } catch (e) {
      if (state is! AsyncData) state = AsyncValue.data(const CharacterData());
    }
  }

  Future<void> doCare(String action) async {
    try {
      final res = await ApiClient.instance.post('/character/care', data: {'action': action});
      final m = res.data as Map<String, dynamic>;
      final stats = m['stats'] as Map<String, dynamic>? ?? {};
      final stateMap = m['state'] as Map<String, dynamic>? ?? {};
      state.whenData((d) {
        state = AsyncValue.data(d.copyWith(
          stability:   (stats['stability']   as num?)?.toDouble(),
          innerEnergy: (stats['innerEnergy'] as num?)?.toDouble(),
          vitality:    (stats['vitality']    as num?)?.toDouble(),
          happiness:   (stats['happiness']   as num?)?.toDouble(),
          mood:        stateMap['mood'] as String?,
          growthPath:  m['growthPath']  as String?,
        ));
      });
    } catch (_) {}
  }
}

// ─── Character Ownership ──────────────────────────────────────────────────────

// hana & sora are free; all others must be purchased
const Map<String, int> kCharacterPrices = {
  'hana':  0,     // FREE
  'sora':  0,     // FREE
  'tora':  200,
  'mizu':  250,
  'kaze':  200,
  'luna':  300,
  'yuki':  280,
  'hoshi': 320,
  'arco':  350,
  'neon':  400,
};

final ownedCharactersProvider = StateNotifierProvider<OwnedItemsNotifier, Set<String>>((ref) {
  return OwnedItemsNotifier('owned_characters', {'hana', 'sora'});
});

// ─── Outfit/Accessory Ownership (SharedPreferences) ───────────────────────────

const Map<String, int> kOutfitPrices = {
  'sakura':  0,
  'ice':     150,
  'thunder': 200,
  'fire':    300,
  'rainbow': 350,
};

const Map<String, int> kAccessoryPrices = {
  'leaf':  0,
  'bow':   120,
  'star':  180,
  'crown': 250,
  'luna':  280,
};

final ownedOutfitsProvider = StateNotifierProvider<OwnedItemsNotifier, Set<String>>((ref) {
  return OwnedItemsNotifier('owned_outfits', {'sakura'});
});

final ownedAccessoriesProvider = StateNotifierProvider<OwnedItemsNotifier, Set<String>>((ref) {
  return OwnedItemsNotifier('owned_accessories', {'leaf'});
});

class OwnedItemsNotifier extends StateNotifier<Set<String>> {
  final String _key;
  OwnedItemsNotifier(this._key, Set<String> defaults) : super(defaults) { _load(defaults); }

  Future<void> _load(Set<String> defaults) async {
    final prefs = await SharedPreferences.getInstance();
    final stored = prefs.getStringList(_key);
    state = stored != null ? {...defaults, ...stored} : defaults;
  }

  Future<void> add(String id) async {
    state = {...state, id};
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, state.toList());
  }

  bool owns(String id) => state.contains(id);
}

// ─── Coin Reward Event ────────────────────────────────────────────────────────

class CoinRewardEvent {
  final int amount;
  final String reason;
  CoinRewardEvent({required this.amount, required this.reason});
}

final coinRewardEventProvider = StateProvider<CoinRewardEvent?>((ref) => null);
