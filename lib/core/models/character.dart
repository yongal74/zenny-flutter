import 'package:flutter/foundation.dart';

/// Emotional state derived from hunger level.
enum CharacterMood { happy, neutral, sad }

/// Immutable character model.
/// Hunger decays at 30 points per 12 hours.
@immutable
class Character {
  final String id;
  final String userId;
  final String name;
  final int level;
  final int exp;
  final double hunger;
  final int zenCoins;
  final DateTime lastFedAt;
  final DateTime createdAt;

  const Character({
    required this.id,
    required this.userId,
    required this.name,
    required this.level,
    required this.exp,
    required this.hunger,
    required this.zenCoins,
    required this.lastFedAt,
    required this.createdAt,
  });

  static const double _decayPer12Hours = 30.0;

  CharacterMood get mood {
    if (hunger >= 70) return CharacterMood.happy;
    if (hunger >= 40) return CharacterMood.neutral;
    return CharacterMood.sad;
  }

  Character withHungerDecayedAt(DateTime now) {
    final double hoursElapsed = now.difference(lastFedAt).inSeconds / 3600.0;
    if (hoursElapsed <= 0) return this;
    final double decay = (hoursElapsed / 12.0) * _decayPer12Hours;
    final double newHunger = (hunger - decay).clamp(0.0, 100.0);
    return copyWith(hunger: newHunger);
  }

  Character copyWith({
    String? id,
    String? userId,
    String? name,
    int? level,
    int? exp,
    double? hunger,
    int? zenCoins,
    DateTime? lastFedAt,
    DateTime? createdAt,
  }) {
    return Character(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      name: name ?? this.name,
      level: level ?? this.level,
      exp: exp ?? this.exp,
      hunger: hunger ?? this.hunger,
      zenCoins: zenCoins ?? this.zenCoins,
      lastFedAt: lastFedAt ?? this.lastFedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Character.fromJson(Map<String, dynamic> json) => Character(
        id: json['id'] as String,
        userId: json['userId'] as String,
        name: json['name'] as String? ?? 'Zenny',
        level: json['level'] as int,
        exp: json['exp'] as int,
        hunger: (json['hunger'] as num).toDouble(),
        zenCoins: json['zenCoins'] as int? ?? 0,
        lastFedAt: json['lastFedAt'] != null
            ? DateTime.parse(json['lastFedAt'] as String)
            : DateTime.now(),
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'] as String)
            : DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'name': name,
        'level': level,
        'exp': exp,
        'hunger': hunger,
        'zenCoins': zenCoins,
        'lastFedAt': lastFedAt.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Character &&
          id == other.id &&
          userId == other.userId &&
          name == other.name &&
          level == other.level &&
          exp == other.exp &&
          hunger == other.hunger &&
          zenCoins == other.zenCoins &&
          lastFedAt == other.lastFedAt &&
          createdAt == other.createdAt;

  @override
  int get hashCode => Object.hash(id, userId, name, level, exp, hunger, zenCoins, lastFedAt, createdAt);

  @override
  String toString() =>
      'Character(id: $id, name: $name, level: $level, exp: $exp, hunger: $hunger, mood: $mood)';
}
