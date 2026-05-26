// lib/views/today_workout_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../models/user_profile.dart';
import '../models/workout_model.dart';
import '../widgets/info_card.dart';

class TodayWorkoutView extends StatelessWidget {
  const TodayWorkoutView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GymController>();
    final profile = controller.profile;
    final plan = controller.weeklyPlan;
    final workout = controller.selectedWorkout;
    final nextWorkout = controller.nextWorkout;

    if (profile == null || plan == null || workout == null) {
      return const Center(
        child: Text('Chưa có hồ sơ tập luyện. Vui lòng thiết lập thông tin trước.'),
      );
    }

    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Card(
            color: const Color(0xFF111827),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Xin chào, ${profile.fullName}',
                    style: const TextStyle(
                      color: Colors.white70,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    plan.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    plan.overview,
                    style: const TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: _darkMetric(
                          'Số buổi/tuần',
                          '${plan.sessionsPerWeek} buổi',
                        ),
                      ),
                      Expanded(
                        child: _darkMetric(
                          'Ngày nghỉ',
                          plan.restDayNames.join(', '),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          InfoCard(
            title: 'Mục tiêu hiện tại',
            value: '${_goalLabel(profile.goal)} • ${_experienceLabel(profile.experienceLevel)}',
            icon: Icons.flag,
          ),
          const SizedBox(height: 12),
          _WorkoutCard(workout: workout),
          const SizedBox(height: 12),
          if (!workout.isRestDay) _ProgressCard(workout: workout),
          const SizedBox(height: 12),
          if (workout.isCompleted && !workout.isRestDay)
            Card(
              color: Colors.green.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Hoàn thành buổi tập hôm nay!',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      nextWorkout == null
                          ? 'Bạn đã hoàn thành toàn bộ lịch tuần.'
                          : 'Buổi tập tiếp theo: ${nextWorkout.dayName} - ${nextWorkout.title}',
                    ),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: controller.goToNextWorkoutDay,
                      icon: const Icon(Icons.arrow_forward),
                      label: const Text('Chuyển sang ngày tập tiếp theo'),
                    ),
                  ],
                ),
              ),
            ),
          if (!workout.isRestDay)
            TextButton.icon(
              onPressed: controller.resetSelectedDayProgress,
              icon: const Icon(Icons.refresh),
              label: const Text('Reset tiến độ ngày này'),
            ),
        ],
      ),
    );
  }

  Widget _darkMetric(String title, String value) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(color: Colors.white54, fontSize: 12),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  String _goalLabel(FitnessGoal goal) {
    switch (goal) {
      case FitnessGoal.fatLoss:
        return 'Giảm mỡ';
      case FitnessGoal.weightGain:
        return 'Tăng cân';
      case FitnessGoal.muscleGain:
        return 'Tăng cơ';
      case FitnessGoal.generalFitness:
        return 'Sức khỏe tổng quát';
    }
  }

  String _experienceLabel(ExperienceLevel level) {
    switch (level) {
      case ExperienceLevel.beginner:
        return 'Người mới tập';
      case ExperienceLevel.intermediate:
        return 'Đã tập 3-12 tháng';
      case ExperienceLevel.advanced:
        return 'Tập lâu / nâng cao';
    }
  }
}

class _WorkoutCard extends StatelessWidget {
  final DailyWorkout workout;

  const _WorkoutCard({required this.workout});

  @override
  Widget build(BuildContext context) {
    final controller = context.read<GymController>();

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        workout.dayName,
                        style: TextStyle(
                          color: Colors.green.shade700,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        workout.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                if (!workout.isRestDay)
                  CircleAvatar(
                    backgroundColor: Colors.green.shade50,
                    child: Text(
                      '${(workout.progress * 100).round()}%',
                      style: TextStyle(
                        color: Colors.green.shade700,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: workout.muscleGroups
                  .map((group) => Chip(label: Text(group)))
                  .toList(),
            ),
            const SizedBox(height: 10),
            Text('Phương pháp: ${workout.trainingMethod}'),
            const SizedBox(height: 8),
            Text('Khởi động: ${workout.warmup}'),
            const SizedBox(height: 8),
            Text('Kết thúc: ${workout.cooldown}'),
            const Divider(height: 24),
            if (workout.isRestDay)
              const Text(
                'Hôm nay là ngày nghỉ. Bạn có thể đi bộ nhẹ, giãn cơ và ngủ đủ để phục hồi.',
              )
            else
              ...workout.exercises.map((exercise) {
                return CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: exercise.isCompleted,
                  onChanged: (_) => controller.toggleExercise(exercise.id),
                  title: Text(
                    exercise.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Padding(
                    padding: const EdgeInsets.only(top: 4),
                    child: Text(
                      '${exercise.muscleGroup} • ${exercise.sets} hiệp x ${exercise.reps} • Nghỉ ${exercise.restSeconds}s\n'
                          '${exercise.method}: ${exercise.instruction}',
                    ),
                  ),
                );
              }),
          ],
        ),
      ),
    );
  }
}

class _ProgressCard extends StatelessWidget {
  final DailyWorkout workout;

  const _ProgressCard({required this.workout});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tiến độ hôm nay: ${workout.completedCount}/${workout.exercises.length} bài'),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: workout.progress),
          ],
        ),
      ),
    );
  }
}