// lib/models/exercise_model.dart

class ExerciseModel {
  final String id;
  final String name;
  final String muscleGroup;
  final String equipment;
  final String level;
  final String description;
  final String breathingGuide;
  final List<String> commonMistakes;
  final String videoUrl;

  const ExerciseModel({
    required this.id,
    required this.name,
    required this.muscleGroup,
    required this.equipment,
    required this.level,
    required this.description,
    required this.breathingGuide,
    required this.commonMistakes,
    this.videoUrl = '',
  });

  // Alias để các view/controller cũ đang gọi exercise.breathing vẫn chạy được.
  String get breathing => breathingGuide;

  ExerciseModel copyWith({
    String? id,
    String? name,
    String? muscleGroup,
    String? equipment,
    String? level,
    String? description,
    String? breathingGuide,
    List<String>? commonMistakes,
    String? videoUrl,
  }) {
    return ExerciseModel(
      id: id ?? this.id,
      name: name ?? this.name,
      muscleGroup: muscleGroup ?? this.muscleGroup,
      equipment: equipment ?? this.equipment,
      level: level ?? this.level,
      description: description ?? this.description,
      breathingGuide: breathingGuide ?? this.breathingGuide,
      commonMistakes: commonMistakes ?? this.commonMistakes,
      videoUrl: videoUrl ?? this.videoUrl,
    );
  }
}
