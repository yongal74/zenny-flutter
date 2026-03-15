/// EXP/Level threshold map.
/// Key = level number, Value = minimum EXP required to reach that level.
const Map<int, int> expThresholds = {
  1: 0,
  2: 100,
  3: 250,
  4: 500,
  5: 800,
  6: 1200,
  7: 2000,
};

/// Maximum level in the game.
const int maxLevel = 7;

/// Returns the level for a given total [exp] amount.
int calcLevel(int exp) {
  for (int level = maxLevel; level >= 1; level--) {
    if (exp >= expThresholds[level]!) {
      return level;
    }
  }
  return 1;
}

/// Returns a progress value between 0.0 and 1.0 representing how far the
/// character has progressed within their current [level] given their total [exp].
double getExpProgress(int level, int exp) {
  if (level >= maxLevel) return 1.0;
  final int currentThreshold = expThresholds[level]!;
  final int nextThreshold = expThresholds[level + 1]!;
  final int range = nextThreshold - currentThreshold;
  if (range <= 0) return 1.0;
  final double progress = (exp - currentThreshold) / range;
  return progress.clamp(0.0, 1.0);
}

/// Returns the EXP required to reach the next level.
int expForNextLevel(int exp) {
  final level = calcLevel(exp);
  if (level >= maxLevel) return expThresholds[maxLevel]!;
  return expThresholds[level + 1]!;
}

/// Returns true if exp crossed a level boundary.
bool didLevelUp(int oldExp, int newExp) {
  return calcLevel(oldExp) < calcLevel(newExp);
}
