import 'api_client.dart';

class AuthService {
  static Future<Map<String, dynamic>> loginAsGuest() async {
    final res = await ApiClient.instance.post('/auth/guest');
    final data = res.data as Map<String, dynamic>;
    await ApiClient.setToken(data['token'] as String);
    return data;
  }

  static Future<bool> ensureAuth() async {
    final token = await ApiClient.getToken();
    if (token != null) return true;
    try {
      await loginAsGuest();
      return true;
    } catch (_) {
      return false;
    }
  }
}
