// lib/views/schedule_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../models/workout_model.dart';

class ScheduleView extends StatelessWidget {
  const ScheduleView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GymController>(
      builder: (context, controller, child) {
        final plan = controller.weeklyPlan;
        if (plan == null) return const Center(child: Text('Chưa có lịch tập.'));

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(plan.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(plan.overview),
                    const SizedBox(height: 12),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        Chip(label: Text('${plan.sessionsPerWeek} buổi/tuần')),
                        Chip(label: Text('Nghỉ: ${plan.restDayNames.join(', ')}')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            ...List.generate(plan.days.length, (index) {
              final day = plan.days[index];
              return _DayCard(
                day: day,
                isSelected: controller.selectedDayIndex == index,
                onTap: () => controller.selectDay(index),
              );
            }),
          ],
        );
      },
    );
  }
}

class _DayCard extends StatelessWidget {
  final DailyWorkout day;
  final bool isSelected;
  final VoidCallback onTap;

  const _DayCard({required this.day, required this.isSelected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: day.isRestDay ? Colors.grey.shade200 : Theme.of(context).colorScheme.primaryContainer,
                        borderRadius: BorderRadius.circular(16),
                        border: isSelected ? Border.all(color: Theme.of(context).colorScheme.primary, width: 2) : null,
                      ),
                      alignment: Alignment.center,
                      child: Icon(day.isRestDay ? Icons.self_improvement : Icons.fitness_center),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(day.dayName, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                          Text('${day.title} • ${day.estimatedMinutes} phút'),
                        ],
                      ),
                    ),
                    if (day.isRestDay)
                      const Chip(label: Text('Rest'))
                    else
                      Chip(label: Text('${day.exercises.length} bài')),
                  ],
                ),
                const SizedBox(height: 12),
                Text(day.trainingMethod, style: TextStyle(color: Colors.grey.shade700)),
                if (day.exercises.isNotEmpty) ...[
                  const Divider(height: 24),
                  ...day.exercises.map(
                        (exercise) => Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Icon(
                            exercise.isCompleted ? Icons.check_circle : Icons.radio_button_unchecked,
                            size: 18,
                            color: exercise.isCompleted ? Colors.green : null,
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text('${exercise.name} • ${exercise.sets} x ${exercise.reps} • nghỉ ${exercise.restSeconds}s'),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
