import 'package:flutter/material.dart';

import '../models/exercise_model.dart';
import '../models/nutrition_model.dart';
import '../models/user_profile.dart';
import '../models/workout_model.dart';
import '../services/nutrition_service.dart';
import '../services/workout_plan_service.dart';
import '../utils/gym_calculator.dart';

class GymController extends ChangeNotifier {
  final WorkoutPlanService _planService = WorkoutPlanService();
  final NutritionService _nutritionService = NutritionService();

  UserProfile? _profile;
  WeeklyPlan? _weeklyPlan;
  NutritionAdvice? _nutritionAdvice;
  int _selectedDayIndex = 0;

  UserProfile? get profile => _profile;
  WeeklyPlan? get weeklyPlan => _weeklyPlan;
  NutritionAdvice? get nutritionAdvice => _nutritionAdvice;
  int get selectedDayIndex => _selectedDayIndex;
  bool get hasProfile => _profile != null && _weeklyPlan != null;

  DailyWorkout? get selectedWorkout {
    final plan = _weeklyPlan;
    if (plan == null || plan.days.isEmpty) return null;
    final index = _selectedDayIndex.clamp(0, plan.days.length - 1).toInt();
    return plan.days[index];
  }

  DailyWorkout? get nextWorkout {
    final plan = _weeklyPlan;
    if (plan == null) return null;

    for (int offset = 1; offset <= plan.days.length; offset++) {
      final nextIndex = (_selectedDayIndex + offset) % plan.days.length;
      final day = plan.days[nextIndex];
      if (!day.isRestDay) return day;
    }
    return null;
  }

  double get bmi => _profile == null ? 0 : GymCalculator.bmi(weightKg: _profile!.weightKg, heightCm: _profile!.heightCm);
  double get bmr => _profile == null ? 0 : GymCalculator.bmr(_profile!);
  double get tdee => _profile == null ? 0 : GymCalculator.tdee(_profile!);
  double get targetCalories => _profile == null ? 0 : GymCalculator.targetCalories(_profile!);

  final List<ExerciseModel> exerciseLibrary = const [
    ExerciseModel(
      id: 'squat',
      name: 'Squat',
      muscleGroup: 'Chân/Mông',
      equipment: 'Barbell hoặc Bodyweight',
      level: 'Cơ bản - Nâng cao',
      description: 'Bài compound giúp phát triển chân, mông và core.',
      breathingGuide: 'Hít vào khi hạ xuống, thở ra khi đứng lên.',
      commonMistakes: ['Gối đổ vào trong', 'Cong lưng dưới', 'Nhón gót quá nhiều'],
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
      id: 'romanian_deadlift',
      name: 'Romanian Deadlift',
      muscleGroup: 'Đùi sau/Mông',
      equipment: 'Barbell/Dumbbell',
      level: 'Trung bình',
      description: 'Bài hip hinge tập trung vào đùi sau, mông và lưng dưới.',
      breathingGuide: 'Hít vào khi hạ tạ, thở ra khi kéo hông về trước.',
      commonMistakes: ['Cong lưng', 'Gập gối quá nhiều', 'Để tạ rời xa thân người'],
    ),
    ExerciseModel(
      id: 'plank',
      name: 'Plank',
      muscleGroup: 'Core',
      equipment: 'Không cần dụng cụ',
      level: 'Cơ bản',
      description: 'Bài giữ thân người giúp tăng ổn định core.',
      breathingGuide: 'Thở đều, không nín thở.',
      commonMistakes: ['Võng lưng', 'Đẩy hông quá cao', 'Nín thở'],
    ),
  ];

  void submitProfile(UserProfile profile) {
    _profile = profile;
    _weeklyPlan = _planService.generatePlan(profile);
    _nutritionAdvice = _nutritionService.buildAdvice(profile);
    _selectedDayIndex = _firstWorkoutDayIndex(_weeklyPlan!);
    notifyListeners();
  }

  void editProfile() {
    _profile = null;
    _weeklyPlan = null;
    _nutritionAdvice = null;
    _selectedDayIndex = 0;
    notifyListeners();
  }

  void selectDay(int index) {
    final plan = _weeklyPlan;
    if (plan == null) return;
    if (index < 0 || index >= plan.days.length) return;
    _selectedDayIndex = index;
    notifyListeners();
  }

  void toggleExercise(String exerciseId) {
    final workout = selectedWorkout;
    if (workout == null || workout.isRestDay) return;

    final index = workout.exercises.indexWhere((item) => item.id == exerciseId);
    if (index == -1) return;

    final exercise = workout.exercises[index];
    workout.exercises[index] = exercise.copyWith(isCompleted: !exercise.isCompleted);
    notifyListeners();
  }

  void goToNextWorkoutDay() {
    final plan = _weeklyPlan;
    final next = nextWorkout;
    if (plan == null || next == null) return;
    _selectedDayIndex = next.dayIndex;
    notifyListeners();
  }

  void resetSelectedDayProgress() {
    final workout = selectedWorkout;
    if (workout == null || workout.isRestDay) return;
    for (var index = 0; index < workout.exercises.length; index++) {
      workout.exercises[index] = workout.exercises[index].copyWith(isCompleted: false);
    }
    notifyListeners();
  }

  int _firstWorkoutDayIndex(WeeklyPlan plan) {
    final index = plan.days.indexWhere((day) => !day.isRestDay);
    return index == -1 ? 0 : index;
  }
}
