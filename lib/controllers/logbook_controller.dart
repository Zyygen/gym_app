// lib/controllers/logbook_controller.dart

import 'dart:async';

import 'package:flutter/material.dart';

import '../models/exercise_set.dart';

class LogbookExercise {
  String name;
  List<ExerciseSet> sets;
  int restTimeSeconds;
  bool isSuperset;
  String note;

  LogbookExercise({
    required this.name,
    required this.sets,
    this.restTimeSeconds = 90,
    this.isSuperset = false,
    this.note = '',
  });

  int get completedSets => sets.where((set) => set.isCompleted).length;

  int get totalSets => sets.length;

  double get totalVolume => sets.fold(0, (sum, set) => sum + set.volume);

  double get bestOneRepMax {
    if (sets.isEmpty) return 0;
    return sets.map((set) => set.estimatedOneRepMax).reduce((a, b) => a > b ? a : b);
  }

  LogbookExercise copy() {
    return LogbookExercise(
      name: name,
      restTimeSeconds: restTimeSeconds,
      isSuperset: isSuperset,
      note: note,
      sets: sets.map((set) => set.copy()).toList(),
    );
  }
}

class LogbookSession {
  final DateTime date;
  final String name;
  final List<LogbookExercise> exercises;

  LogbookSession({
    required this.date,
    required this.name,
    required this.exercises,
  });

  int get completedSets =>
      exercises.fold(0, (sum, exercise) => sum + exercise.completedSets);

  int get totalSets =>
      exercises.fold(0, (sum, exercise) => sum + exercise.totalSets);

  double get totalVolume =>
      exercises.fold(0, (sum, exercise) => sum + exercise.totalVolume);

  String get dateLabel {
    final day = date.day.toString().padLeft(2, '0');
    final month = date.month.toString().padLeft(2, '0');
    return '$day/$month/${date.year}';
  }
}

class LogbookController extends ChangeNotifier {
  List<LogbookExercise> todayWorkout = [
    LogbookExercise(
      name: 'Bench Press',
      restTimeSeconds: 120,
      sets: [
        ExerciseSet(reps: 10, weight: 60),
        ExerciseSet(reps: 8, weight: 65),
        ExerciseSet(reps: 6, weight: 70),
      ],
    ),
    LogbookExercise(
      name: 'Barbell Row',
      restTimeSeconds: 105,
      sets: [
        ExerciseSet(reps: 10, weight: 40),
        ExerciseSet(reps: 10, weight: 45),
      ],
    ),
  ];

  final List<LogbookSession> history = [];

  Timer? _timer;
  int _remainingSeconds = 0;
  int _initialTimerSeconds = 0;

  int get remainingSeconds => _remainingSeconds;

  bool get isTimerRunning => _timer?.isActive ?? false;

  double get timerProgress {
    if (_initialTimerSeconds <= 0) return 0;
    return 1 - (_remainingSeconds / _initialTimerSeconds);
  }

  int get totalSets => todayWorkout.fold(0, (sum, exercise) => sum + exercise.totalSets);

  int get completedSets => todayWorkout.fold(0, (sum, exercise) => sum + exercise.completedSets);

  double get todayVolume => todayWorkout.fold(0, (sum, exercise) => sum + exercise.totalVolume);

  double get bestOneRepMax {
    if (todayWorkout.isEmpty) return 0;
    return todayWorkout.map((exercise) => exercise.bestOneRepMax).reduce((a, b) => a > b ? a : b);
  }

  String get restTimerLabel {
    final minutes = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final seconds = (_remainingSeconds % 60).toString().padLeft(2, '0');
    return '$minutes:$seconds';
  }

  void addExercise(
      String name, {
        int sets = 3,
        int reps = 10,
        double weight = 20,
        int restTimeSeconds = 90,
      }) {
    todayWorkout.add(
      LogbookExercise(
        name: name,
        restTimeSeconds: restTimeSeconds,
        sets: List.generate(sets, (_) => ExerciseSet(reps: reps, weight: weight)),
      ),
    );
    notifyListeners();
  }

  void removeExercise(int exerciseIndex) {
    if (!_isValidExerciseIndex(exerciseIndex)) return;
    todayWorkout.removeAt(exerciseIndex);
    notifyListeners();
  }

  void addSet(int exerciseIndex) {
    if (!_isValidExerciseIndex(exerciseIndex)) return;
    final sets = todayWorkout[exerciseIndex].sets;
    if (sets.isNotEmpty) {
      final lastSet = sets.last.copyWith(isCompleted: false);
      sets.add(lastSet);
    } else {
      sets.add(ExerciseSet(reps: 10, weight: 20));
    }
    notifyListeners();
  }

  void removeSet(int exerciseIndex, int setIndex) {
    if (!_isValidSetIndex(exerciseIndex, setIndex)) return;
    todayWorkout[exerciseIndex].sets.removeAt(setIndex);
    notifyListeners();
  }

  void updateSet(
      int exerciseIndex,
      int setIndex,
      int reps,
      double weight, {
        ExerciseSetType? type,
      }) {
    if (!_isValidSetIndex(exerciseIndex, setIndex)) return;
    final set = todayWorkout[exerciseIndex].sets[setIndex];
    set.reps = reps < 0 ? 0 : reps;
    set.weight = weight < 0 ? 0 : weight;
    if (type != null) set.type = type;
    notifyListeners();
  }

  void updateSetType(int exerciseIndex, int setIndex, ExerciseSetType type) {
    if (!_isValidSetIndex(exerciseIndex, setIndex)) return;
    todayWorkout[exerciseIndex].sets[setIndex].type = type;
    notifyListeners();
  }

  void toggleSetCompletion(int exerciseIndex, int setIndex) {
    if (!_isValidSetIndex(exerciseIndex, setIndex)) return;
    final exercise = todayWorkout[exerciseIndex];
    final set = exercise.sets[setIndex];
    set.isCompleted = !set.isCompleted;
    if (set.isCompleted) {
      startRestTimer(exercise.restTimeSeconds);
    }
    notifyListeners();
  }

  void toggleSuperset(int exerciseIndex) {
    if (!_isValidExerciseIndex(exerciseIndex)) return;
    final exercise = todayWorkout[exerciseIndex];
    exercise.isSuperset = !exercise.isSuperset;
    notifyListeners();
  }

  void updateRestTime(int exerciseIndex, int seconds) {
    if (!_isValidExerciseIndex(exerciseIndex)) return;
    todayWorkout[exerciseIndex].restTimeSeconds = seconds.clamp(15, 300).toInt();
    notifyListeners();
  }

  void startRestTimer(int seconds) {
    _timer?.cancel();
    _initialTimerSeconds = seconds.clamp(1, 3600).toInt();
    _remainingSeconds = _initialTimerSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds <= 1) {
        timer.cancel();
        _remainingSeconds = 0;
      } else {
        _remainingSeconds--;
      }
      notifyListeners();
    });
    notifyListeners();
  }

  void stopRestTimer() {
    _timer?.cancel();
    _remainingSeconds = 0;
    _initialTimerSeconds = 0;
    notifyListeners();
  }

  void copyPreviousWorkout() {
    if (history.isEmpty) return;
    todayWorkout = history.last.exercises.map((exercise) => exercise.copy()).toList();
    for (final exercise in todayWorkout) {
      for (final set in exercise.sets) {
        set.isCompleted = false;
      }
    }
    notifyListeners();
  }

  void finishWorkout() {
    history.add(
      LogbookSession(
        date: DateTime.now(),
        name: 'Buổi tập ${history.length + 1}',
        exercises: todayWorkout.map((exercise) => exercise.copy()).toList(),
      ),
    );
    notifyListeners();
  }

  void resetToday() {
    stopRestTimer();
    todayWorkout = [];
    notifyListeners();
  }

  bool _isValidExerciseIndex(int index) => index >= 0 && index < todayWorkout.length;

  bool _isValidSetIndex(int exerciseIndex, int setIndex) {
    return _isValidExerciseIndex(exerciseIndex) &&
        setIndex >= 0 &&
        setIndex < todayWorkout[exerciseIndex].sets.length;
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}
