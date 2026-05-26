// lib/views/nutrition_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../widgets/info_card.dart';

class NutritionView extends StatelessWidget {
  const NutritionView({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GymController>();
    final advice = controller.nutritionAdvice;
    final plan = controller.weeklyPlan;

    if (advice == null) return const Center(child: Text('Chưa có gợi ý dinh dưỡng.'));

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        InfoCard(
          title: 'Calo mục tiêu',
          value: advice.caloriesHint,
          icon: Icons.local_fire_department_outlined,
          color: Colors.orange.shade700,
        ),
        InfoCard(
          title: 'Macro',
          value: advice.macroHint,
          icon: Icons.pie_chart_outline,
          color: Colors.blue.shade700,
        ),
        const SizedBox(height: 12),
        _ListCard(
          title: 'Ăn gì sau tập?',
          icon: Icons.restaurant,
          items: advice.afterWorkoutMeals,
        ),
        const SizedBox(height: 12),
        _ListCard(
          title: 'Nguyên tắc mỗi ngày',
          icon: Icons.checklist,
          items: advice.dailyRules,
        ),
        if (plan != null) ...[
          const SizedBox(height: 12),
          _ListCard(
            title: 'Tip theo lịch tập',
            icon: Icons.tips_and_updates_outlined,
            items: plan.nutritionTips,
          ),
        ],
      ],
    );
  }
}

class _ListCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<String> items;

  const _ListCard({required this.title, required this.icon, required this.items});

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
                Icon(icon),
                const SizedBox(width: 8),
                Text(title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 12),
            ...items.map(
                  (item) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(Icons.check_circle_outline, size: 18, color: Colors.green),
                    const SizedBox(width: 8),
                    Expanded(child: Text(item)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
