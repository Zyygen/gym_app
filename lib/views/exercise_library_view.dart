import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/auth_controller.dart';
import '../models/workout_model.dart';
// import 'subscription/paywall_view.dart'; // Bỏ comment khi bạn tạo file paywall

class ExerciseLibraryView extends StatelessWidget {
  const ExerciseLibraryView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // 1. Lấy thông tin user hiện tại từ AuthController
    final authController = context.watch<AuthController>();
    final isUserPremium = authController.currentUser?.isPremiumActive ?? false;

    // 2. Dữ liệu giả lập (Sau này lấy từ ExerciseController)
    final List<WorkoutExercise> mockExercises = [
      WorkoutExercise(id: '1', name: 'Hít đất cơ bản', muscleGroup: 'Ngực', isPremium: false),
      WorkoutExercise(id: '2', name: 'Đẩy ngực tạ đòn (Nâng cao)', muscleGroup: 'Ngực', isPremium: true),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Thư viện bài tập')),
      body: ListView.builder(
        itemCount: mockExercises.length,
        itemBuilder: (context, index) {
          final exercise = mockExercises[index];

          // 3. Logic kiểm tra hiển thị
          if (exercise.isPremium && !isUserPremium) {
            return ListTile(
              title: Text(exercise.name),
              subtitle: const Text("Yêu cầu tài khoản Premium", style: TextStyle(color: Colors.red)),
              trailing: const Icon(Icons.lock, color: Colors.amber),
              onTap: () {
                // Tạm thời show SnackBar nếu chưa có màn hình Paywall
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Vui lòng nâng cấp Premium để xem bài tập này')),
                );
                // Navigator.push(context, MaterialPageRoute(builder: (_) => const PaywallView()));
              },
            );
          } else {
            return ListTile(
              title: Text(exercise.name),
              trailing: const Icon(Icons.play_arrow, color: Colors.green),
              onTap: () {
                // Mở bài tập bình thường
              },
            );
          }
        },
      ),
    );
  }
}