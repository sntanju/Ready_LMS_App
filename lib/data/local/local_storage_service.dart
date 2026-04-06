import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String boxName = "appBox";

  Future<Box> _openBox() async {
    return await Hive.openBox(boxName);
  }
  Future<void> setLoggedIn(bool value) async {
    final box = await _openBox();
    await box.put("isLoggedIn", value);
  }

  Future<bool> isLoggedIn() async {
    final box = await _openBox();
    return box.get("isLoggedIn", defaultValue: false);
  }

  Future<void> setRole(String role) async {
    final box = await _openBox();
    await box.put("role", role);
  }

  Future<String?> getRole() async {
    final box = await _openBox();
    return box.get("role");
  }

  Future<void> setOnboardingDone(bool value) async {
    final box = await _openBox();
    await box.put("onboardingDone", value);
  }

  Future<bool> isOnboardingDone() async {
    final box = await _openBox();
    return box.get("onboardingDone", defaultValue: false);
  }
}