import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

class ShopItem {
  final String id;
  final String name;
  final String type; // skin, accessory
  final String slot; // skin, hat, face, body, pet, aura
  final String category;
  final int price;
  final String rarity; // common, rare, epic, legendary
  final String imageUrl;
  final String? bgTheme;
  final int levelRequired;
  final bool owned;
  final bool equipped;
  final bool canBuy;

  const ShopItem({
    required this.id,
    required this.name,
    required this.type,
    required this.slot,
    required this.category,
    required this.price,
    required this.rarity,
    required this.imageUrl,
    this.bgTheme,
    required this.levelRequired,
    required this.owned,
    required this.equipped,
    required this.canBuy,
  });

  factory ShopItem.fromJson(Map<String, dynamic> json) {
    return ShopItem(
      id: json['id'] as String,
      name: _cleanName(json['name'] as String? ?? ''),
      type: json['type'] as String? ?? 'accessory',
      slot: json['slot'] as String? ?? 'hat',
      category: json['category'] as String? ?? 'general',
      price: json['price'] as int? ?? 0,
      rarity: json['rarity'] as String? ?? 'common',
      imageUrl: json['imageUrl'] as String? ?? '',
      bgTheme: json['bgTheme'] as String?,
      levelRequired: json['levelRequired'] as int? ?? 1,
      owned: json['owned'] as bool? ?? false,
      equipped: json['equipped'] as bool? ?? false,
      canBuy: json['canBuy'] as bool? ?? true,
    );
  }

  // Some names have garbled emoji bytes — strip non-ASCII prefix if present
  static String _cleanName(String raw) {
    // Remove leading non-letter/emoji garbage characters
    final cleaned = raw.replaceAll(RegExp(r'^[^\w\s🌸⭐🌊👑🌙💎🔮✨🌟🎭]+'), '').trim();
    return cleaned.isEmpty ? raw : cleaned;
  }

  String get displayEmoji {
    switch (slot) {
      case 'skin': return '✨';
      case 'hat': return '🎩';
      case 'face': return '😊';
      case 'body': return '👗';
      case 'pet': return '🐰';
      case 'aura': return '💫';
      case 'staff': return '🪄';
      default: return '🎁';
    }
  }

  Color get rarityColor {
    switch (rarity) {
      case 'legendary': return AppColors.gold;
      case 'epic': return AppColors.primary;
      case 'rare': return AppColors.accent;
      default: return AppColors.textSecondary;
    }
  }

  Color get themeColor {
    if (bgTheme != null) {
      switch (bgTheme) {
        case 'starlight': return const Color(0xFF4A5FC1);
        case 'sakura': return const Color(0xFFFFB7C5);
        case 'ocean': return const Color(0xFF00B4A0);
        case 'forest': return const Color(0xFF2D7D4F);
        case 'royal': return const Color(0xFF8B5CF6);
        case 'sunset': return const Color(0xFFFF7043);
      }
    }
    switch (slot) {
      case 'skin': return const Color(0xFF7C5CFC);
      case 'hat': return const Color(0xFF00D4C8);
      case 'face': return const Color(0xFFFFB7C5);
      case 'pet': return const Color(0xFFF4C542);
      case 'aura': return const Color(0xFF8B5CF6);
      default: return const Color(0xFF7C5CFC);
    }
  }
}
