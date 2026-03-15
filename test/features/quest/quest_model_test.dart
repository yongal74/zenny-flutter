import 'package:flutter_test/flutter_test.dart';
import 'package:zenny/core/models/quest.dart';

void main() {
  late Quest incomplete;
  late Quest completed;

  setUp(() {
    incomplete = Quest(
      id: 'q1', userId: 'u1',
      title: 'Morning Meditation', description: '10-min session',
      expReward: 50, coinReward: 20, hunger: 60,
      completedAt: null, createdAt: DateTime(2026, 3, 14, 8, 0),
    );
    completed = Quest(
      id: 'q2', userId: 'u1',
      title: 'Evening Reflection', description: '5-min journal',
      expReward: 30, coinReward: 15, hunger: 80,
      completedAt: DateTime(2026, 3, 14, 20, 0),
      createdAt: DateTime(2026, 3, 14, 8, 0),
    );
  });

  group('isCompleted', () {
    test('false when completedAt is null', () => expect(incomplete.isCompleted, isFalse));
    test('true when completedAt is set', () => expect(completed.isCompleted, isTrue));
  });

  group('coinRewardWithBonus', () {
    test('no bonus when hunger < 70', () => expect(incomplete.coinRewardWithBonus, equals(20)));
    test('20% bonus when hunger >= 70', () {
      // 15 * 1.2 = 18
      expect(completed.coinRewardWithBonus, equals(18));
    });
    test('bonus floored (7 coins, 20% = 1.4 → 1)', () {
      final q = incomplete.copyWith(hunger: 70, coinReward: 7);
      expect(q.coinRewardWithBonus, equals(8));
    });
  });

  group('copyWith', () {
    test('marks quest completed', () {
      final now = DateTime(2026, 3, 14, 10, 0);
      final updated = incomplete.copyWith(completedAt: now);
      expect(updated.isCompleted, isTrue);
    });

    test('does not mutate original', () {
      incomplete.copyWith(coinReward: 999);
      expect(incomplete.coinReward, equals(20));
    });
  });
}
