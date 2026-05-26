// lib/controllers/exercise_controller.dart

import 'package:flutter/material.dart';

import '../models/exercise_model.dart';

class ExerciseController extends ChangeNotifier {
  final List<ExerciseModel> exercises = const [
    ExerciseModel(
      id: 'pushup',
      name: 'Push-up',
      muscleGroup: 'Ngực/Tay sau',
      equipment: 'Không cần dụng cụ',
      level: 'Cơ bản',
      description: 'Bài đẩy thân trên bằng trọng lượng cơ thể, phù hợp cho người mới.',
      breathingGuide: 'Hít vào khi hạ người, thở ra khi đẩy lên.',
      commonMistakes: ['Võng lưng', 'Hạ người chưa đủ sâu', 'Mở khuỷu quá rộng'],
    ),
    ExerciseModel(
      id: 'squat',
      name: 'Squat',
      muscleGroup: 'Chân/Mông',
      equipment: 'Không cần dụng cụ hoặc Barbell',
      level: 'Cơ bản',
      description: 'Bài tập thân dưới quan trọng, giúp phát triển chân, mông và core.',
      breathingGuide: 'Hít vào khi xuống, thở ra khi đứng lên.',
      commonMistakes: ['Gối đổ vào trong', 'Nhón gót', 'Cong lưng'],
    ),
    ExerciseModel(
      id: 'bench_press',
      name: 'Bench Press',
      muscleGroup: 'Ngực/Tay sau',
      equipment: 'Barbell/Dumbbell',
      level: 'Trung bình',
      description: 'Bài đẩy ngực chính để tăng sức mạnh thân trên.',
      breathingGuide: 'Hít vào khi hạ tạ, thở ra khi đẩy tạ lên.',
      commonMistakes: ['Mở khuỷu quá rộng', 'Nảy tạ trên ngực', 'Không giữ bả vai ổn định'],
    ),
    ExerciseModel(
      id: 'lat_pulldown',
      name: 'Lat Pulldown',
      muscleGroup: 'Lưng/Xô',
      equipment: 'Máy kéo xô',
      level: 'Cơ bản',
      description: 'Bài kéo dọc giúp phát triển xô và lưng trên.',
      breathingGuide: 'Thở ra khi kéo xuống, hít vào khi đưa tay lên.',
      commonMistakes: ['Kéo bằng tay quá nhiều', 'Ngả người quá sâu', 'Rướn cổ về trước'],
    ),
    ExerciseModel(
      id: 'plank',
      name: 'Plank',
      muscleGroup: 'Core',
      equipment: 'Không cần dụng cụ',
      level: 'Cơ bản',
      description: 'Bài giữ thân người giúp tăng ổn định vùng core.',
      breathingGuide: 'Thở đều, không nín thở.',
      commonMistakes: ['Võng lưng', 'Đẩy hông quá cao', 'Nín thở'],
    ),
  ];

  List<ExerciseModel> searchExercises(String query) {
    final normalized = query.trim().toLowerCase();
    if (normalized.isEmpty) return exercises;

    return exercises.where((exercise) {
      return exercise.name.toLowerCase().contains(normalized) ||
          exercise.muscleGroup.toLowerCase().contains(normalized) ||
          exercise.equipment.toLowerCase().contains(normalized) ||
          exercise.level.toLowerCase().contains(normalized);
    }).toList();
  }
}
