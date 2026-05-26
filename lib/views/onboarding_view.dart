// lib/views/onboarding_view.dart

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import '../models/user_profile.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _phoneController = TextEditingController();
  final _weightController = TextEditingController(text: '65');
  final _heightController = TextEditingController(text: '170');
  final _ageController = TextEditingController(text: '22');

  Gender _gender = Gender.male;
  FitnessGoal _goal = FitnessGoal.muscleGain;
  ExperienceLevel _experienceLevel = ExperienceLevel.beginner;

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _weightController.dispose();
    _heightController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Thiết lập hồ sơ tập luyện')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          'Chào mừng bạn đến với Gym Manager',
                          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Điền thông tin để app gợi ý lịch tập, số buổi/tuần, ngày nghỉ và dinh dưỡng sau tập phù hợp.',
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                _buildTextField(
                  controller: _fullNameController,
                  label: 'Họ tên',
                  icon: Icons.person,
                  validator: (value) => value == null || value.trim().isEmpty ? 'Vui lòng nhập họ tên' : null,
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  controller: _phoneController,
                  label: 'Số điện thoại',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                  validator: (value) => value == null || value.trim().length < 8 ? 'Vui lòng nhập số điện thoại hợp lệ' : null,
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildTextField(
                        controller: _weightController,
                        label: 'Cân nặng (kg)',
                        icon: Icons.monitor_weight,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: _positiveNumberValidator,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildTextField(
                        controller: _heightController,
                        label: 'Chiều cao (cm)',
                        icon: Icons.height,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        validator: _positiveNumberValidator,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildTextField(
                  controller: _ageController,
                  label: 'Tuổi',
                  icon: Icons.cake,
                  keyboardType: TextInputType.number,
                  validator: (value) {
                    final age = int.tryParse(value ?? '');
                    if (age == null || age < 10 || age > 90) return 'Tuổi nên nằm trong khoảng 10-90';
                    return null;
                  },
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<Gender>(
                  value: _gender,
                  decoration: const InputDecoration(labelText: 'Giới tính', prefixIcon: Icon(Icons.wc)),
                  items: Gender.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))).toList(),
                  onChanged: (value) => setState(() => _gender = value ?? _gender),
                ),
                const SizedBox(height: 12),
                DropdownButtonFormField<FitnessGoal>(
                  value: _goal,
                  decoration: const InputDecoration(labelText: 'Mục tiêu', prefixIcon: Icon(Icons.flag)),
                  items: FitnessGoal.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))).toList(),
                  onChanged: (value) => setState(() => _goal = value ?? _goal),
                ),
                const SizedBox(height: 8),
                Text(_goal.shortDescription, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 12),
                DropdownButtonFormField<ExperienceLevel>(
                  value: _experienceLevel,
                  decoration: const InputDecoration(labelText: 'Kinh nghiệm tập', prefixIcon: Icon(Icons.trending_up)),
                  items: ExperienceLevel.values.map((item) => DropdownMenuItem(value: item, child: Text(item.label))).toList(),
                  onChanged: (value) => setState(() => _experienceLevel = value ?? _experienceLevel),
                ),
                const SizedBox(height: 8),
                Text(_experienceLevel.trainingStyle, style: TextStyle(color: Colors.grey.shade700)),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: _submit,
                  icon: const Icon(Icons.auto_awesome),
                  label: const Text('Tạo lịch tập cá nhân'),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    backgroundColor: Colors.green.shade700,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
    );
  }

  String? _positiveNumberValidator(String? value) {
    final parsed = double.tryParse((value ?? '').replaceAll(',', '.'));
    if (parsed == null || parsed <= 0) return 'Vui lòng nhập số hợp lệ';
    return null;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final profile = UserProfile(
      fullName: _fullNameController.text.trim(),
      phoneNumber: _phoneController.text.trim(),
      weightKg: double.parse(_weightController.text.replaceAll(',', '.')),
      heightCm: double.parse(_heightController.text.replaceAll(',', '.')),
      gender: _gender,
      age: int.parse(_ageController.text),
      goal: _goal,
      experienceLevel: _experienceLevel,
    );

    context.read<GymController>().submitProfile(profile);
  }
}
