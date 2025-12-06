import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorage {
  static final LocalStorage instance = LocalStorage._internal();
  LocalStorage._internal() {
    _storage = const FlutterSecureStorage();
  }

  late final FlutterSecureStorage _storage;

  Future<void> setAccessToken(String token) async {
    await _storage.write(key: StorageKey.accessToken, value: token);
  }

  Future<void> setRefreshToken(String token) async {
    await _storage.write(key: StorageKey.refreshToken, value: token);
  }

  Future<String> getAccessToken() async {
    return await _storage.read(key: StorageKey.accessToken) ?? '';
  }

  Future<String> getRefreshToken() async {
    return await _storage.read(key: StorageKey.refreshToken) ?? '';
  }

  Future<void> removeAccessToken() async {
    await _storage.delete(key: StorageKey.accessToken);
  }

  Future<void> removeRefreshToken() async {
    await _storage.delete(key: StorageKey.refreshToken);
  }

  Future<void> clear() async {
    await _storage.deleteAll();
  }
}

class StorageKey {
  static final String accessToken = 'access_token';
  static final String refreshToken = 'refresh_token';
}
