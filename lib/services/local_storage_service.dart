class LocalStorageService {
  final Map<String, String> _memory = {};

  Future<void> saveString(String key, String value) async {
    _memory[key] = value;
  }

  Future<String?> readString(String key) async {
    return _memory[key];
  }

  Future<void> remove(String key) async {
    _memory.remove(key);
  }

  Future<void> clear() async {
    _memory.clear();
  }
}
