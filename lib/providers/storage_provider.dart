import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../data/local/local_storage_service.dart';

final storageProvider = Provider<LocalStorageService>((ref) {
  return LocalStorageService();
});