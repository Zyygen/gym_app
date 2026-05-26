// lib/models/exercise_set.dart

enum ExerciseSetType { warmup, normal, drop, failure }

extension ExerciseSetTypeText on ExerciseSetType {
  String get label {
    switch (this) {
      case ExerciseSetType.warmup:
        return 'Warm-up';
      case ExerciseSetType.normal:
        return 'Normal';
      case ExerciseSetType.drop:
        return 'Drop set';
      case ExerciseSetType.failure:
        return 'Failure';
    }
  }
}

class ExerciseSet {
  int reps;
  double weight;
  bool isCompleted;
  ExerciseSetType type;

  ExerciseSet({
    required this.reps,
    required this.weight,
    this.isCompleted = false,
    this.type = ExerciseSetType.normal,
  });

  double get volume => reps * weight;

  double get estimatedOneRepMax {
    if (weight <= 0 || reps <= 0) return 0;
    return weight * (1 + reps / 30);
  }

  ExerciseSet copy() {
    return ExerciseSet(
      reps: reps,
      weight: weight,
      isCompleted: isCompleted,
      type: type,
    );
  }

  ExerciseSet copyWith({
    int? reps,
    double? weight,
    bool? isCompleted,
    ExerciseSetType? type,
  }) {
    return ExerciseSet(
      reps: reps ?? this.reps,
      weight: weight ?? this.weight,
      isCompleted: isCompleted ?? this.isCompleted,
      type: type ?? this.type,
    );
  }
}
