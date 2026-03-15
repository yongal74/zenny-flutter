import 'package:flutter/foundation.dart';

@immutable
class MeditationTrack {
  final String id;
  final String title;
  final String type; // breathing, guided, nature, bodyscan
  final String emotion;
  final String audioUrl;
  final String musicUrl;
  final String imageUrl;
  final int duration; // seconds
  final String lang;

  const MeditationTrack({
    required this.id,
    required this.title,
    required this.type,
    required this.emotion,
    required this.audioUrl,
    required this.musicUrl,
    required this.imageUrl,
    required this.duration,
    required this.lang,
  });

  factory MeditationTrack.fromJson(Map<String, dynamic> json) {
    return MeditationTrack(
      id: json['id'] as String,
      title: json['title'] as String,
      type: json['type'] as String? ?? 'guided',
      emotion: json['emotion'] as String? ?? 'calm',
      audioUrl: json['audioUrl'] as String? ?? '',
      musicUrl: json['musicUrl'] as String? ?? '',
      imageUrl: json['imageUrl'] as String? ?? '',
      duration: json['duration'] as int? ?? 300,
      lang: json['lang'] as String? ?? 'en',
    );
  }

  String get formattedDuration {
    final m = duration ~/ 60;
    final s = duration % 60;
    if (s == 0) return '$m min';
    return '${m}m ${s}s';
  }

  String get typeLabel {
    switch (type) {
      case 'breathing': return 'Breathing';
      case 'guided': return 'Guided';
      case 'nature': return 'Nature';
      case 'bodyscan': return 'Body Scan';
      case 'sleep': return 'Sleep';
      default: return type[0].toUpperCase() + type.substring(1);
    }
  }

  String get subtitle => '$typeLabel · $formattedDuration';
}
