import 'exercise_set.dart';

class WorkoutExercise {
  String id;
  String name;
  String muscleGroup;
  bool isPremium;
  List<ExerciseSet> sets;

  WorkoutExercise({
    required this.id,
    required this.name,
    this.muscleGroup = '',
    this.isPremium = false,
    this.sets = const [],
  });
}

class DailyWorkout {
  String dayName;
  String title;
  List<WorkoutExercise> exercises;
  bool isRestDay;

  DailyWorkout({
    required this.dayName,
    this.title = '',
    this.exercises = const [],
    this.isRestDay = false,
  });
}

class WeeklyPlan {
  String planName;
  List<DailyWorkout> days;

  WeeklyPlan({
    required this.planName,
    required this.days,
  });
}