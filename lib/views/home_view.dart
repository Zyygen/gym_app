// lib/views/home_view.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../controllers/gym_controller.dart';
import 'exercise_library_view.dart';
import 'logbook_view.dart';
import 'nutrition_view.dart';
import 'onboarding_view.dart';
import 'profile_view.dart';
import 'schedule_view.dart';
import 'today_workout_view.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  int _selectedIndex = 0;

  static const List<String> _titles = [
    'Hôm nay',
    'Lịch tuần',
    'Bài tập',
    'Dinh dưỡng',
    'Logbook',
    'Hồ sơ',
  ];

  static const List<Widget> _pages = [
    TodayWorkoutView(),
    ScheduleView(),
    ExerciseLibraryView(),
    NutritionView(),
    LogbookView(),
    ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<GymController>();

    if (!controller.hasProfile) {
      return const OnboardingView();
    }

    final profile = controller.profile;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        actions: [
          if (profile != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: Text(
                  profile.fullName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ),
            ),
          IconButton(
            tooltip: 'Sửa hồ sơ',
            onPressed: () => context.read<GymController>().editProfile(),
            icon: const Icon(Icons.manage_accounts_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.today_outlined),
            selectedIcon: Icon(Icons.today),
            label: 'Hôm nay',
          ),
          NavigationDestination(
            icon: Icon(Icons.calendar_month_outlined),
            selectedIcon: Icon(Icons.calendar_month),
            label: 'Lịch',
          ),
          NavigationDestination(
            icon: Icon(Icons.fitness_center_outlined),
            selectedIcon: Icon(Icons.fitness_center),
            label: 'Bài tập',
          ),
          NavigationDestination(
            icon: Icon(Icons.restaurant_outlined),
            selectedIcon: Icon(Icons.restaurant),
            label: 'Ăn uống',
          ),
          NavigationDestination(
            icon: Icon(Icons.edit_note_outlined),
            selectedIcon: Icon(Icons.edit_note),
            label: 'Logbook',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Hồ sơ',
          ),
        ],
      ),
    );
  }
}