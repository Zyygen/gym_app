// lib/views/dashboard_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../controllers/logbook_controller.dart';
import '../models/user_profile.dart';
import '../widgets/stat_card.dart';

class DashboardView extends StatelessWidget {
  const DashboardView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer2<GymController, LogbookController>(
      builder: (context, gymController, logbookController, child) {
        final profile = gymController.profile;
        final plan = gymController.weeklyPlan;
        final today = gymController.selectedWorkout;

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _WelcomeCard(
              profile: profile,
              title: plan?.title ?? 'Chưa có lịch tập',
              overview: plan?.overview ??
                  'Hãy nhập hồ sơ ban đầu để app tạo lịch tập cá nhân.',
            ),
            const SizedBox(height: 16),

            GridView.count(
              crossAxisCount: MediaQuery.of(context).size.width > 700 ? 4 : 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.08,
              children: [
                StatCard(
                  title: 'BMI',
                  value: gymController.bmi <= 0
                      ? '--'
                      : gymController.bmi.toStringAsFixed(1),
                  subtitle: profile?.bmiStatus ?? 'Chưa có dữ liệu',
                  icon: Icons.monitor_weight_outlined,
                ),
                StatCard(
                  title: 'TDEE',
                  value: gymController.tdee <= 0
                      ? '--'
                      : '${gymController.tdee.toStringAsFixed(0)} kcal',
                  subtitle: 'Năng lượng duy trì/ngày',
                  icon: Icons.local_fire_department_outlined,
                ),
                StatCard(
                  title: 'Volume hôm nay',
                  value: '${logbookController.todayVolume.toStringAsFixed(0)} kg',
                  subtitle:
                  '${logbookController.completedSets}/${logbookController.totalSets} sets xong',
                  icon: Icons.trending_up,
                ),
                StatCard(
                  title: 'Best 1RM',
                  value:
                  '${logbookController.bestOneRepMax.toStringAsFixed(1)} kg',
                  subtitle: 'Ước tính theo Epley',
                  icon: Icons.emoji_events_outlined,
                ),
              ],
            ),

            const SizedBox(height: 16),

            if (logbookController.isTimerRunning)
              _TimerBanner(controller: logbookController),

            if (logbookController.isTimerRunning) const SizedBox(height: 16),

            if (today != null) _TodayFocusCard(controller: gymController),

            const SizedBox(height: 16),
            _HistoryPreview(controller: logbookController),
          ],
        );
      },
    );
  }
}

class _WelcomeCard extends StatelessWidget {
  final UserProfile? profile;
  final String title;
  final String overview;

  const _WelcomeCard({
    required this.profile,
    required this.title,
    required this.overview,
  });

  @override
  Widget build(BuildContext context) {
    final profile = this.profile;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Tổng quan', style: Theme.of(context).textTheme.labelLarge),
            const SizedBox(height: 6),
            Text(
              profile == null ? 'Gym Manager' : 'Xin chào, ${profile.fullName}',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),
            Text(title),
            const SizedBox(height: 6),
            Text(
              overview,
              style: TextStyle(color: Colors.grey.shade700),
            ),
            if (profile != null) ...[
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  Chip(label: Text(_goalLabel(profile.goal))),
                  Chip(label: Text(_experienceLabel(profile.experienceLevel))),
                  Chip(label: Text(_genderLabel(profile.gender))),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _TimerBanner extends StatelessWidget {
  final LogbookController controller;

  const _TimerBanner({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.timer_outlined),
                const SizedBox(width: 8),
                Text(
                  'Rest Timer',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                Text(
                  controller.restTimerLabel,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: controller.timerProgress.clamp(0, 1).toDouble(),
            ),
          ],
        ),
      ),
    );
  }
}

class _TodayFocusCard extends StatelessWidget {
  final GymController controller;

  const _TodayFocusCard({required this.controller});

  @override
  Widget build(BuildContext context) {
    final today = controller.selectedWorkout;

    if (today == null) {
      return const SizedBox.shrink();
    }

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Buổi tập đang chọn',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('${today.dayName} • ${today.title}'),
            const SizedBox(height: 6),
            Text(
              today.isRestDay
                  ? 'Hôm nay là ngày nghỉ/phục hồi.'
                  : '${today.exercises.length} bài • ${(today.progress * 100).round()}% hoàn thành',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: today.muscleGroups
                  .map((group) => Chip(label: Text(group)))
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class _HistoryPreview extends StatelessWidget {
  final LogbookController controller;

  const _HistoryPreview({required this.controller});

  @override
  Widget build(BuildContext context) {
    if (controller.history.isEmpty) {
      return const Card(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: Text('Chưa có lịch sử buổi tập nào trong logbook.'),
        ),
      );
    }

    final latest = controller.history.last;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Buổi tập đã lưu gần nhất',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text('${latest.name} • ${latest.dateLabel}'),
            const SizedBox(height: 6),
            Text(
              '${latest.completedSets}/${latest.totalSets} sets • ${latest.totalVolume.toStringAsFixed(0)} kg volume',
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ],
        ),
      ),
    );
  }
}

String _genderLabel(Gender gender) {
  switch (gender) {
    case Gender.male:
      return 'Nam';
    case Gender.female:
      return 'Nữ';
  }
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