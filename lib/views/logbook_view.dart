// lib/views/logbook_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/logbook_controller.dart';
import '../models/exercise_set.dart';

class LogbookView extends StatelessWidget {
  const LogbookView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<LogbookController>(
      builder: (context, controller, child) {
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            _WorkoutActions(controller: controller),
            const SizedBox(height: 12),
            if (controller.isTimerRunning) _RestTimerCard(controller: controller),
            const SizedBox(height: 12),
            if (controller.todayWorkout.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Logbook đang trống. Hãy thêm bài tập từ thư viện hoặc nút bên trên.'),
                ),
              )
            else
              ...List.generate(controller.todayWorkout.length, (exerciseIndex) {
                final exercise = controller.todayWorkout[exerciseIndex];
                return _WorkoutExerciseCard(
                  exerciseIndex: exerciseIndex,
                  exercise: exercise,
                  controller: controller,
                );
              }),
          ],
        );
      },
    );
  }
}

class _WorkoutActions extends StatelessWidget {
  final LogbookController controller;

  const _WorkoutActions({required this.controller});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Ghi chép nhanh', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('${controller.completedSets}/${controller.totalSets} sets hoàn thành • ${controller.todayVolume.toStringAsFixed(0)} kg volume'),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: controller.finishWorkout,
                  icon: const Icon(Icons.save_outlined),
                  label: const Text('Lưu buổi tập'),
                ),
                OutlinedButton.icon(
                  onPressed: controller.history.isEmpty ? null : controller.copyPreviousWorkout,
                  icon: const Icon(Icons.copy_all_outlined),
                  label: const Text('Copy buổi trước'),
                ),
                OutlinedButton.icon(
                  onPressed: () => controller.addExercise('Bài tập mới'),
                  icon: const Icon(Icons.add),
                  label: const Text('Thêm nhanh'),
                ),
                TextButton.icon(
                  onPressed: controller.todayWorkout.isEmpty ? null : controller.resetToday,
                  icon: const Icon(Icons.delete_outline),
                  label: const Text('Xóa hôm nay'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RestTimerCard extends StatelessWidget {
  final LogbookController controller;

  const _RestTimerCard({required this.controller});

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
                Text('Rest Timer', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                const Spacer(),
                Text(controller.restTimerLabel, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(value: controller.timerProgress.clamp(0, 1).toDouble()),
            const SizedBox(height: 8),
            TextButton.icon(
              onPressed: controller.stopRestTimer,
              icon: const Icon(Icons.stop_circle_outlined),
              label: const Text('Dừng timer'),
            ),
          ],
        ),
      ),
    );
  }
}

class _WorkoutExerciseCard extends StatelessWidget {
  final int exerciseIndex;
  final LogbookExercise exercise;
  final LogbookController controller;

  const _WorkoutExerciseCard({required this.exerciseIndex, required this.exercise, required this.controller});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(exercise.name, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                        const SizedBox(height: 4),
                        Text('${exercise.completedSets}/${exercise.totalSets} sets • 1RM ${exercise.bestOneRepMax.toStringAsFixed(1)} kg'),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Xóa bài',
                    onPressed: () => controller.removeExercise(exerciseIndex),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  FilterChip(
                    label: const Text('Superset'),
                    selected: exercise.isSuperset,
                    onSelected: (_) => controller.toggleSuperset(exerciseIndex),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.timer_outlined, size: 18),
                    label: Text('Nghỉ ${exercise.restTimeSeconds}s'),
                    onPressed: () => _showRestTimeSheet(context),
                  ),
                ],
              ),
              const Divider(height: 24),
              const _SetHeader(),
              const SizedBox(height: 8),
              ...List.generate(exercise.sets.length, (setIndex) {
                final set = exercise.sets[setIndex];
                return _SetRow(
                  exerciseIndex: exerciseIndex,
                  setIndex: setIndex,
                  set: set,
                  controller: controller,
                );
              }),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => controller.addSet(exerciseIndex),
                      icon: const Icon(Icons.add),
                      label: const Text('Thêm set'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showRestTimeSheet(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (context) {
        final options = [45, 60, 75, 90, 120, 180];
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Chọn thời gian nghỉ', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                children: options.map((seconds) {
                  return ChoiceChip(
                    label: Text('${seconds}s'),
                    selected: exercise.restTimeSeconds == seconds,
                    onSelected: (_) {
                      controller.updateRestTime(exerciseIndex, seconds);
                      Navigator.pop(context);
                    },
                  );
                }).toList(),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SetHeader extends StatelessWidget {
  const _SetHeader();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        SizedBox(width: 48, child: Text('Set')),
        Expanded(child: Text('Kg')),
        SizedBox(width: 8),
        Expanded(child: Text('Reps')),
        SizedBox(width: 112, child: Text('Loại')),
        SizedBox(width: 48),
      ],
    );
  }
}

class _SetRow extends StatelessWidget {
  final int exerciseIndex;
  final int setIndex;
  final ExerciseSet set;
  final LogbookController controller;

  const _SetRow({
    required this.exerciseIndex,
    required this.setIndex,
    required this.set,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(width: 48, child: Text('${setIndex + 1}')),
          Expanded(
            child: TextFormField(
              initialValue: set.weight.toStringAsFixed(set.weight.truncateToDouble() == set.weight ? 0 : 1),
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: const InputDecoration(isDense: true),
              onChanged: (value) {
                final weight = double.tryParse(value.replaceAll(',', '.')) ?? set.weight;
                controller.updateSet(exerciseIndex, setIndex, set.reps, weight);
              },
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: TextFormField(
              initialValue: set.reps.toString(),
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(isDense: true),
              onChanged: (value) {
                final reps = int.tryParse(value) ?? set.reps;
                controller.updateSet(exerciseIndex, setIndex, reps, set.weight);
              },
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 104,
            child: DropdownButtonFormField<ExerciseSetType>(
              value: set.type,
              decoration: const InputDecoration(isDense: true),
              items: ExerciseSetType.values
                  .map((type) => DropdownMenuItem(value: type, child: Text(type.label, overflow: TextOverflow.ellipsis)))
                  .toList(),
              onChanged: (type) {
                if (type != null) controller.updateSetType(exerciseIndex, setIndex, type);
              },
            ),
          ),
          Checkbox(
            value: set.isCompleted,
            onChanged: (_) => controller.toggleSetCompletion(exerciseIndex, setIndex),
          ),
        ],
      ),
    );
  }
}
