// lib/utils/gym_calculator.dart

import '../models/user_profile.dart';

class GymCalculator {
  static double bmi({required double weightKg, required double heightCm}) {
    final heightM = heightCm / 100;
    if (heightM <= 0) return 0;
    return weightKg / (heightM * heightM);
  }

  static double bmr(UserProfile profile) {
    if (profile.gender == Gender.female) {
      return 10 * profile.weightKg + 6.25 * profile.heightCm - 5 * profile.age - 161;
    }
    return 10 * profile.weightKg + 6.25 * profile.heightCm - 5 * profile.age + 5;
  }

  static double tdee(UserProfile profile) {
    return bmr(profile) * _activityFactor(profile.experienceLevel);
  }

  static double targetCalories(UserProfile profile) {
    final base = tdee(profile);
    switch (profile.goal) {
      case FitnessGoal.fatLoss:
        return base - 350;
      case FitnessGoal.weightGain:
        return base + 350;
      case FitnessGoal.muscleGain:
        return base + 200;
      case FitnessGoal.generalFitness:
        return base;
    }
  }

  static double proteinMin(UserProfile profile) => profile.weightKg * 1.6;

  static double proteinMax(UserProfile profile) => profile.weightKg * 2.2;

  static double oneRepMax({required double weight, required int reps}) {
    if (weight <= 0 || reps <= 0) return 0;
    return weight * (1 + reps / 30);
  }

  static double _activityFactor(ExperienceLevel level) {
    switch (level) {
      case ExperienceLevel.beginner:
        return 1.375;
      case ExperienceLevel.intermediate:
        return 1.55;
      case ExperienceLevel.advanced:
        return 1.725;
    }
  }
}
