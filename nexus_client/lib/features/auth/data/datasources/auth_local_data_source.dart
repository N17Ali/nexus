import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<String?> getToken();
  Future<void> cacheToken(String token);
  Future<void> deleteToken();
}

const cachedAuthToken = 'CACHED_AUTH_TOKEN';

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final SharedPreferences sharedPreferences;

  AuthLocalDataSourceImpl({required this.sharedPreferences});

  @override
  Future<void> cacheToken(String token) {
    return sharedPreferences.setString(cachedAuthToken, token);
  }

  @override
  Future<String?> getToken() {
    final token = sharedPreferences.getString(cachedAuthToken);
    if (token != null) {
      return Future.value(token);
    } else {
      return Future.value(null);
    }
  }

  @override
  Future<void> deleteToken() {
    return sharedPreferences.remove(cachedAuthToken);
  }
}
