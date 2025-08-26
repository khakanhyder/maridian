import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:meridian/models/login_data.dart';
import 'package:meridian/models/user_profile.dart';

class AppPreferences {
  static final _instance = AppPreferences._singleton();

  factory AppPreferences() => _instance;

  AppPreferences._singleton();
  final _storage = const FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  Future<LoginData?> getLoginData() async {
    final savedLoginData = await _storage.read(key: 'login-data');

    if (savedLoginData != null) {
      final decodedData = jsonDecode(savedLoginData);
      final loginData = LoginData.fromJson(decodedData);
      return loginData;
    }

    return null;
  }

  Future<void> saveLoginData(LoginData loginData) async {
    final data = jsonEncode(loginData.toJson());
    await _storage.write(key: 'login-data', value: data);
  }

  Future<UserProfile?> getUserProfile() async {
    final savedUserProfile = await _storage.read(key: 'user-profile');

    if (savedUserProfile != null) {
      final decodedData = jsonDecode(savedUserProfile);
      final userProfileData = UserProfile.fromJson(decodedData);
      return userProfileData;
    }
    return null;
  }

  Future<void> saveUserProfile(UserProfile userProfile) async {
    final data = jsonEncode(userProfile.toJson());
    await _storage.write(key: 'user-profile', value: data);
  }

  Future<void> saveKey(String key, String value) async {
    await _storage.write(key: key, value: value);
  }

  Future<String?> getKey(String key) async {
    return await _storage.read(key: key);
  }

  Future<void> deleteKey(String key) async {
    return await _storage.delete(key: key);
  }

  Future<void> clear() async => await _storage.deleteAll();
}
