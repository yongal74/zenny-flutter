import 'api_client.dart';
import '../models/meditation_track.dart';

class MeditationService {
  static Future<List<MeditationTrack>> getTracks({String lang = 'en'}) async {
    final res = await ApiClient.instance.get('/meditation/tracks');
    final list = res.data as List<dynamic>;
    return list
        .map((e) => MeditationTrack.fromJson(e as Map<String, dynamic>))
        .where((t) => t.lang == lang)
        .toList();
  }
}
