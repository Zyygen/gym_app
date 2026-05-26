// lib/views/profile_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../models/user_profile.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<GymController>(
      builder: (context, controller, child) {
        final profile = controller.profile;

        if (profile == null) {
          return const Center(
            child: Text('Chưa có hồ sơ. Vui lòng nhập thông tin ban đầu.'),
          );
        }

        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hồ sơ cá nhân',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _InfoRow(label: 'Họ tên', value: profile.fullName),
                    _InfoRow(label: 'Số điện thoại', value: profile.phoneNumber),
                    _InfoRow(label: 'Giới tính', value: _genderLabel(profile.gender)),
                    _InfoRow(label: 'Tuổi', value: '${profile.age}'),
                    _InfoRow(
                      label: 'Chiều cao',
                      value: '${profile.heightCm.toStringAsFixed(0)} cm',
                    ),
                    _InfoRow(
                      label: 'Cân nặng',
                      value: '${profile.weightKg.toStringAsFixed(1)} kg',
                    ),
                    _InfoRow(label: 'Mục tiêu', value: _goalLabel(profile.goal)),
                    _InfoRow(
                      label: 'Kinh nghiệm',
                      value: _experienceLabel(profile.experienceLevel),
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: controller.editProfile,
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('Nhập lại hồ sơ'),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Chỉ số cơ thể',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _MetricTile(
                      label: 'BMI',
                      value: controller.bmi.toStringAsFixed(1),
                      description: profile.bmiStatus,
                    ),
                    _MetricTile(
                      label: 'BMR',
                      value: '${controller.bmr.toStringAsFixed(0)} kcal',
                      description: 'Năng lượng nền cơ thể cần mỗi ngày',
                    ),
                    _MetricTile(
                      label: 'TDEE',
                      value: '${controller.tdee.toStringAsFixed(0)} kcal',
                      description: 'Năng lượng duy trì theo mức vận động',
                    ),
                    _MetricTile(
                      label: 'Calo mục tiêu',
                      value: '${controller.targetCalories.toStringAsFixed(0)} kcal',
                      description: 'Đã điều chỉnh theo mục tiêu tập luyện',
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Before / After',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Row(
                      children: [
                        Expanded(child: _PhotoPlaceholder(title: 'Before')),
                        SizedBox(width: 12),
                        Expanded(child: _PhotoPlaceholder(title: 'After')),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Bản demo dùng placeholder. Sau này có thể thêm image_picker để lưu ảnh tiến trình.',
                      style: TextStyle(color: Colors.grey.shade700),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          SizedBox(
            width: 115,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey.shade700),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }
}

class _MetricTile extends StatelessWidget {
  final String label;
  final String value;
  final String description;

  const _MetricTile({
    required this.label,
    required this.value,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(description),
      trailing: Text(
        value,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class _PhotoPlaceholder extends StatelessWidget {
  final String title;

  const _PhotoPlaceholder({required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, color: Colors.grey.shade600),
          const SizedBox(height: 8),
          Text(title),
        ],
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