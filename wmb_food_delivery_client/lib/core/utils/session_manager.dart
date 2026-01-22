import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  final SharedPreferences _prefs;
  static const String _authTokenKey = 'auth_token';
  static const String _userIdKey = 'user_id';

  SessionManager(this._prefs);

  Future<void> saveAuthToken(String token) async {
    await _prefs.setString(_authTokenKey, token);
  }

  String? getAuthToken() {
    return _prefs.getString(_authTokenKey);
  }

  Future<void> saveUserId(String userId) async {
    await _prefs.setString(_userIdKey, userId);
  }

  String? getUserId() {
    return _prefs.getString(_userIdKey);
  }

  Future<void> clearAuthToken() async {
    await _prefs.remove(_authTokenKey);
    await _prefs.remove(_userIdKey);
  }

  bool isUserLoggedIn() {
    final token = getAuthToken();
    return token != null && token.isNotEmpty;
  }

  Future<void> saveLanguage(String languageCode) async {
    await _prefs.setString('language_code', languageCode);
  }

  String? getLanguage() {
    return _prefs.getString('language_code');
  }
}
