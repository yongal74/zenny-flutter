import 'api_client.dart';

class CoachResponse {
  final String message;
  final List<QuickReply> quickReplies;

  const CoachResponse({required this.message, required this.quickReplies});
}

class QuickReply {
  final String id;
  final String emotion;
  final String label;

  const QuickReply({required this.id, required this.emotion, required this.label});

  factory QuickReply.fromJson(Map<String, dynamic> json) {
    return QuickReply(
      id: json['id'] as String? ?? '',
      emotion: json['emotion'] as String? ?? '',
      label: _emotionLabel(json['emotion'] as String? ?? ''),
    );
  }

  static String _emotionLabel(String emotion) {
    switch (emotion) {
      case 'happy': return '😊 Happy';
      case 'anxious': return '😰 Anxious';
      case 'tired': return '😴 Tired';
      case 'stressed': return '😤 Stressed';
      case 'sad': return '😔 Sad';
      case 'confused': return '🤔 Not sure';
      case 'lonely': return '🥺 Lonely';
      default: return emotion;
    }
  }
}

class CoachService {
  static Future<CoachResponse> sendMessage(String message,
      {String? emotion}) async {
    final res = await ApiClient.instance.post('/coach/chat', data: {
      'message': message,
      if (emotion != null) 'emotion': emotion,
    });
    final data = res.data as Map<String, dynamic>;
    final text = data['response'] as String? ??
        data['message'] as String? ??
        data['reply'] as String? ??
        "I'm here for you. 💙";

    final rawReplies = data['quickReplies'] as List<dynamic>? ?? [];
    final replies = rawReplies
        .map((e) => QuickReply.fromJson(e as Map<String, dynamic>))
        .toList();

    return CoachResponse(message: text, quickReplies: replies);
  }
}
