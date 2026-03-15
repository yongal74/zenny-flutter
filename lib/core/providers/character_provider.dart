import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

// ── Character selection ─────────────────────────────────────────────────────

const _kCharKey = 'selected_character';
const _kOutfitKey = 'selected_outfit';
const _kAccKey = 'selected_accessory';

final characterTypeProvider = StateNotifierProvider<CharacterTypeNotifier, String>((ref) {
  return CharacterTypeNotifier();
});

class CharacterTypeNotifier extends StateNotifier<String> {
  CharacterTypeNotifier() : super('hana') {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(_kCharKey) ?? 'hana';
  }

  Future<void> select(String type) async {
    state = type;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kCharKey, type);
  }
}

// ── Outfit selection ────────────────────────────────────────────────────────

final selectedOutfitProvider = StateNotifierProvider<OutfitNotifier, String?>((ref) {
  return OutfitNotifier();
});

class OutfitNotifier extends StateNotifier<String?> {
  OutfitNotifier() : super(null) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(_kOutfitKey);
  }

  Future<void> select(String? id) async {
    state = id;
    final prefs = await SharedPreferences.getInstance();
    if (id == null) prefs.remove(_kOutfitKey);
    else await prefs.setString(_kOutfitKey, id);
  }
}

// ── Accessory selection ─────────────────────────────────────────────────────

final selectedAccessoryProvider = StateNotifierProvider<AccessoryNotifier, String?>((ref) {
  return AccessoryNotifier();
});

class AccessoryNotifier extends StateNotifier<String?> {
  AccessoryNotifier() : super(null) {
    _load();
  }

  Future<void> _load() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getString(_kAccKey);
  }

  Future<void> select(String? id) async {
    state = id;
    final prefs = await SharedPreferences.getInstance();
    if (id == null) prefs.remove(_kAccKey);
    else await prefs.setString(_kAccKey, id);
  }
}
