import 'package:flutter_test/flutter_test.dart';
import 'package:zenny/core/models/character.dart';

void main() {
  late Character base;

  setUp(() {
    base = Character(
      id: 'test-id',
      userId: 'user-1',
      name: 'Zenny',
      level: 1,
      exp: 0,
      hunger: 80,
      zenCoins: 100,
      lastFedAt: DateTime(2026, 3, 14, 12, 0, 0),
      createdAt: DateTime(2026, 3, 14, 0, 0, 0),
    );
  });

  group('hunger decay', () {
    test('decreases by 30 after 12 hours', () {
      final decayed = base.withHungerDecayedAt(DateTime(2026, 3, 14, 24, 0, 0));
      expect(decayed.hunger, closeTo(50.0, 0.1));
    });

    test('decreases by 15 after 6 hours', () {
      final decayed = base.withHungerDecayedAt(DateTime(2026, 3, 14, 18, 0, 0));
      expect(decayed.hunger, closeTo(65.0, 0.1));
    });

    test('does not go below 0', () {
      final decayed = base.withHungerDecayedAt(DateTime(2026, 3, 16, 12, 0, 0));
      expect(decayed.hunger, equals(0.0));
    });

    test('no decay if time has not passed', () {
      final same = base.withHungerDecayedAt(DateTime(2026, 3, 14, 12, 0, 0));
      expect(same.hunger, equals(80.0));
    });
  });

  group('mood', () {
    test('happy when hunger >= 70', () => expect(base.copyWith(hunger: 70).mood, CharacterMood.happy));
    test('happy when hunger = 100', () => expect(base.copyWith(hunger: 100).mood, CharacterMood.happy));
    test('neutral when hunger = 55', () => expect(base.copyWith(hunger: 55).mood, CharacterMood.neutral));
    test('neutral when hunger = 40', () => expect(base.copyWith(hunger: 40).mood, CharacterMood.neutral));
    test('sad when hunger = 39', () => expect(base.copyWith(hunger: 39).mood, CharacterMood.sad));
    test('sad when hunger = 0', () => expect(base.copyWith(hunger: 0).mood, CharacterMood.sad));
  });

  group('copyWith', () {
    test('updates level', () {
      final updated = base.copyWith(level: 3);
      expect(updated.level, equals(3));
      expect(updated.id, equals(base.id));
    });

    test('does not mutate original', () {
      base.copyWith(level: 5, exp: 999);
      expect(base.level, equals(1));
      expect(base.exp, equals(0));
    });
  });

  group('equality', () {
    test('same data equals', () {
      final a = Character(
        id: 'x', userId: 'u', name: 'Z', level: 1, exp: 0,
        hunger: 80, zenCoins: 100,
        lastFedAt: DateTime(2026, 3, 14),
        createdAt: DateTime(2026, 3, 14),
      );
      final b = Character(
        id: 'x', userId: 'u', name: 'Z', level: 1, exp: 0,
        hunger: 80, zenCoins: 100,
        lastFedAt: DateTime(2026, 3, 14),
        createdAt: DateTime(2026, 3, 14),
      );
      expect(a, equals(b));
    });
  });
}
