class NotificationService {
  Future<void> scheduleWorkoutReminder({
    required String title,
    required String body,
    required DateTime scheduledTime,
  }) async {
    // Demo: chưa gọi native notification để project không cần thêm package mới.
  }

  Future<void> cancelAllReminders() async {
    // Demo: chưa cần xử lý gì.
  }
}
