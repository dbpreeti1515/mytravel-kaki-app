import 'package:get_storage/get_storage.dart';

class AppLocalStorage {
  static AppLocalStorage? _instance;
  late final GetStorage _storage;

  AppLocalStorage._internal(String bucketName) {
    _storage = GetStorage(bucketName);
  }

  /// Call this in `main()` before using AppLocalStorage anywhere
  static Future<void> init(String bucketName) async {
    await GetStorage.init(bucketName);
    _instance = AppLocalStorage._internal(bucketName);
  }

  /// Get the singleton instance (MUST call init() first)
  static AppLocalStorage get instance {
    if (_instance == null) {
      throw Exception(
        'AppLocalStorage not initialized. Call AppLocalStorage.init(bucketName) in main().',
      );
    }
    return _instance!;
  }

  /// Clear everything and reset instance
  static Future<void> reset() async {
    await instance.clearAll();
    _instance = null;
  }

  Future<void> writeData<T>(String key, T value) async {
    await _storage.write(key, value);
  }

  Future<void> writeDataIfNull<T>(String key, T value) async {
    if (_storage.read(key) == null) {
      await _storage.write(key, value);
    }
  }

  T? readData<T>(String key) {
    return _storage.read<T>(key);
  }

  Future<void> removeData(String key) async {
    await _storage.remove(key);
  }

  Future<void> clearAll() async {
    await _storage.erase();
  }
}
