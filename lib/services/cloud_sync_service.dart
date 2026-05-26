class CloudSyncService {
  Future<bool> syncWorkoutData() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return true;
  }

  Future<bool> syncUserProfile() async {
    await Future<void>.delayed(const Duration(milliseconds: 300));
    return true;
  }
}