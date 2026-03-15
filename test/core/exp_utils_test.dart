import 'package:flutter_test/flutter_test.dart';
import 'package:zenny/core/utils/exp_utils.dart';

void main() {
  group('calcLevel', () {
    test('returns 1 at exp 0', () => expect(calcLevel(0), equals(1)));
    test('returns 1 at exp 99', () => expect(calcLevel(99), equals(1)));
    test('returns 2 at exp 100', () => expect(calcLevel(100), equals(2)));
    test('returns 3 at exp 250', () => expect(calcLevel(250), equals(3)));
    test('returns 4 at exp 500', () => expect(calcLevel(500), equals(4)));
    test('returns 5 at exp 800', () => expect(calcLevel(800), equals(5)));
    test('returns 6 at exp 1200', () => expect(calcLevel(1200), equals(6)));
    test('returns 7 at exp 2000', () => expect(calcLevel(2000), equals(7)));
    test('returns 7 beyond max', () => expect(calcLevel(9999), equals(7)));
  });

  group('getExpProgress', () {
    test('returns 0.0 at start of level 1', () {
      expect(getExpProgress(1, 0), closeTo(0.0, 0.001));
    });
    test('returns 0.5 at midpoint of level 1 (exp=50)', () {
      expect(getExpProgress(1, 50), closeTo(0.5, 0.001));
    });
    test('returns ~0.333 for level 2 at exp 150', () {
      // Level 2: 100→250 (range=150), at exp=150 → (150-100)/150 = 0.333
      expect(getExpProgress(2, 150), closeTo(0.333, 0.001));
    });
    test('returns 1.0 at max level', () {
      expect(getExpProgress(7, 2000), closeTo(1.0, 0.001));
    });
    test('value always between 0.0 and 1.0', () {
      for (final exp in [0, 50, 100, 250, 800, 1200, 2000, 5000]) {
        final level = calcLevel(exp);
        final progress = getExpProgress(level, exp);
        expect(progress, inInclusiveRange(0.0, 1.0));
      }
    });
  });

  group('expThresholds', () {
    test('has 7 entries', () => expect(expThresholds.length, equals(7)));
    test('level 1 = 0', () => expect(expThresholds[1], equals(0)));
    test('level 7 = 2000', () => expect(expThresholds[7], equals(2000)));
  });

  group('didLevelUp', () {
    test('detects level 1→2', () => expect(didLevelUp(99, 100), isTrue));
    test('no levelup within same level', () => expect(didLevelUp(50, 99), isFalse));
    test('detects level 6→7', () => expect(didLevelUp(1999, 2000), isTrue));
  });

  group('expForNextLevel', () {
    test('next level from 0 is 100', () => expect(expForNextLevel(0), equals(100)));
    test('next level from 100 is 250', () => expect(expForNextLevel(100), equals(250)));
    test('at max level returns max threshold', () => expect(expForNextLevel(2000), equals(2000)));
  });
}
