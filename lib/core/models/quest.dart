import 'package:flutter/foundation.dart';

/// Immutable quest model.
/// [coinRewardWithBonus] adds 20% when character hunger >= 70.
@immutable
class Quest {
  final String id;
  final String userId;
  final String title;
  final String description;
  final int expReward;
  final int coinReward;
  final double hunger;
  final DateTime? completedAt;
  final DateTime createdAt;

  const Quest({
    required this.id,
    required this.userId,
    required this.title,
    required this.description,
    required this.expReward,
    required this.coinReward,
    required this.hunger,
    required this.completedAt,
    required this.createdAt,
  });

  bool get isCompleted => completedAt != null;

  int get coinRewardWithBonus {
    if (hunger >= 70) {
      final int bonus = (coinReward * 0.2).floor();
      return coinReward + bonus;
    }
    return coinReward;
  }

  Quest copyWith({
    String? id,
    String? userId,
    String? title,
    String? description,
    int? expReward,
    int? coinReward,
    double? hunger,
    DateTime? completedAt,
    DateTime? createdAt,
  }) {
    return Quest(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      description: description ?? this.description,
      expReward: expReward ?? this.expReward,
      coinReward: coinReward ?? this.coinReward,
      hunger: hunger ?? this.hunger,
      completedAt: completedAt ?? this.completedAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  factory Quest.fromJson(Map<String, dynamic> json) => Quest(
        id: json['id'] as String,
        userId: json['userId'] as String? ?? '',
        title: json['title'] as String,
        description: json['description'] as String? ?? '',
        expReward: json['expReward'] as int? ?? 0,
        coinReward: json['coinReward'] as int? ?? 0,
        hunger: (json['hunger'] as num?)?.toDouble() ?? 80.0,
        completedAt: json['completedAt'] != null
            ? DateTime.parse(json['completedAt'] as String)
            : null,
        createdAt: json['createdAt'] != null
            ? DateTime.parse(json['createdAt'] as String)
            : DateTime.now(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'userId': userId,
        'title': title,
        'description': description,
        'expReward': expReward,
        'coinReward': coinReward,
        'hunger': hunger,
        'completedAt': completedAt?.toIso8601String(),
        'createdAt': createdAt.toIso8601String(),
      };

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Quest &&
          id == other.id &&
          userId == other.userId &&
          title == other.title &&
          expReward == other.expReward &&
          coinReward == other.coinReward &&
          hunger == other.hunger &&
          completedAt == other.completedAt &&
          createdAt == other.createdAt;

  @override
  int get hashCode =>
      Object.hash(id, userId, title, expReward, coinReward, hunger, completedAt, createdAt);
}
