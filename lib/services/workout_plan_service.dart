// lib/services/workout_plan_service.dart

import '../models/user_profile.dart';
import '../models/workout_model.dart';

class WorkoutPlanService {
  static const List<String> _days = [
    'Thứ 2',
    'Thứ 3',
    'Thứ 4',
    'Thứ 5',
    'Thứ 6',
    'Thứ 7',
    'Chủ nhật',
  ];

  WeeklyPlan generatePlan(UserProfile profile) {
    if (profile.experienceLevel == ExperienceLevel.beginner) {
      return _beginnerPlan(profile);
    }

    switch (profile.goal) {
      case FitnessGoal.fatLoss:
        return _fatLossPlan(profile);
      case FitnessGoal.weightGain:
        return _weightGainPlan(profile);
      case FitnessGoal.muscleGain:
        return _muscleGainPlan(profile);
      case FitnessGoal.generalFitness:
        return _generalFitnessPlan(profile);
    }
  }

  WeeklyPlan _beginnerPlan(UserProfile profile) {
    final days = <DailyWorkout>[
      _workoutDay(
        0,
        'Full Body A - Làm quen kỹ thuật',
        ['Toàn thân', 'Core'],
        'Tập chậm, kiểm soát động tác. Nghỉ 60-90 giây giữa hiệp.',
        [
          _exercise('squat_bodyweight', 'Bodyweight Squat', 'Chân/Mông', 3, '12-15', 75, 'Full body cơ bản', 'Lưng thẳng, hạ hông ra sau, gối hướng theo mũi chân.'),
          _exercise('pushup_knee', 'Knee Push-up', 'Ngực/Tay sau', 3, '8-12', 75, 'Kỹ thuật đẩy', 'Siết bụng, hạ ngực có kiểm soát, không võng lưng.'),
          _exercise('lat_pulldown', 'Lat Pulldown', 'Lưng/Xô', 3, '10-12', 75, 'Kéo cơ bản', 'Kéo khuỷu tay xuống, không giật người.'),
          _exercise('plank', 'Plank', 'Core', 3, '30-45 giây', 60, 'Giữ thân người', 'Giữ đầu-lưng-hông thẳng, thở đều.'),
        ],
      ),
      _restDay(1, 'Nghỉ / đi bộ nhẹ'),
      _workoutDay(
        2,
        'Full Body B - Sức mạnh nền tảng',
        ['Chân', 'Vai', 'Lưng', 'Core'],
        'Tập vừa sức, ưu tiên đúng form hơn mức tạ.',
        [
          _exercise('dumbbell_deadlift', 'Dumbbell Romanian Deadlift', 'Đùi sau/Mông', 3, '10-12', 90, 'Hip hinge', 'Đẩy hông ra sau, lưng trung lập, cảm nhận đùi sau.'),
          _exercise('dumbbell_press', 'Dumbbell Shoulder Press', 'Vai', 3, '10-12', 75, 'Đẩy vai', 'Không ưỡn lưng, đẩy tạ theo đường thẳng.'),
          _exercise('seated_row', 'Seated Cable Row', 'Lưng giữa', 3, '10-12', 75, 'Kéo ngang', 'Kéo về bụng, ép bả vai, không ngả người quá nhiều.'),
          _exercise('dead_bug', 'Dead Bug', 'Core', 3, '10 mỗi bên', 60, 'Kiểm soát core', 'Ép lưng dưới xuống sàn, di chuyển chậm.'),
        ],
      ),
      _restDay(3, 'Nghỉ / giãn cơ 15 phút'),
      _workoutDay(
        4,
        'Full Body C - Đốt calo nhẹ',
        ['Toàn thân', 'Tim mạch'],
        'Kết hợp tạ nhẹ và cardio zone 2. Không tập tới kiệt sức.',
        [
          _exercise('goblet_squat', 'Goblet Squat', 'Chân/Mông', 3, '10-12', 90, 'Tạ nhẹ kiểm soát', 'Giữ tạ sát ngực, ngực mở, gối không đổ vào trong.'),
          _exercise('incline_pushup', 'Incline Push-up', 'Ngực/Tay sau', 3, '10-12', 75, 'Đẩy góc nghiêng', 'Chọn độ cao phù hợp để giữ form đẹp.'),
          _exercise('face_pull', 'Face Pull', 'Vai sau/Lưng trên', 3, '12-15', 60, 'Ổn định vai', 'Kéo dây về ngang mặt, khuỷu tay mở.'),
          _exercise('bike', 'Đạp xe nhẹ', 'Tim mạch', 1, '12-20 phút', 30, 'Cardio zone 2', 'Giữ nhịp thở nói chuyện được, không quá gắng sức.'),
        ],
      ),
      _restDay(5, 'Nghỉ chủ động'),
      _restDay(6, 'Nghỉ hoàn toàn'),
    ];

    return WeeklyPlan(
      title: 'Lộ trình người mới - 3 buổi/tuần',
      sessionsPerWeek: 3,
      overview: 'Phù hợp để học kỹ thuật, tạo thói quen và tránh quá tải trong 4 tuần đầu.',
      days: days,
      restDayNames: _restNames(days),
      nutritionTips: _nutritionTips(profile),
    );
  }

  WeeklyPlan _fatLossPlan(UserProfile profile) {
    final days = <DailyWorkout>[
      _workoutDay(0, 'Upper + Cardio', ['Ngực', 'Lưng', 'Vai', 'Tim mạch'], 'Tập sức mạnh vừa phải, kết thúc bằng cardio 15-20 phút.', [
        _exercise('bench_press', 'Bench Press', 'Ngực', 4, '8-10', 90, 'Compound', 'Hạ tạ kiểm soát, thở ra khi đẩy lên.'),
        _exercise('lat_pulldown', 'Lat Pulldown', 'Lưng/Xô', 4, '10-12', 75, 'Kéo xô', 'Không rướn cổ, kéo khuỷu xuống.'),
        _exercise('shoulder_press', 'Shoulder Press', 'Vai', 3, '10-12', 75, 'Vai', 'Siết bụng, không ưỡn lưng.'),
        _exercise('treadmill', 'Đi bộ dốc/chạy nhẹ', 'Cardio', 1, '15-20 phút', 30, 'Zone 2', 'Giữ nhịp ổn định, không sprint quá sớm.'),
      ]),
      _workoutDay(1, 'Lower + Core', ['Chân', 'Mông', 'Core'], 'Tập chân để tăng tiêu hao năng lượng, thêm core cuối buổi.', [
        _exercise('leg_press', 'Leg Press', 'Chân', 4, '10-12', 90, 'Strength', 'Không khóa gối, hạ sâu vừa khả năng.'),
        _exercise('romanian_deadlift', 'Romanian Deadlift', 'Đùi sau/Mông', 4, '8-10', 90, 'Hip hinge', 'Đẩy hông sau, giữ lưng trung lập.'),
        _exercise('walking_lunge', 'Walking Lunge', 'Chân/Mông', 3, '12 mỗi bên', 75, 'Unilateral', 'Bước vừa đủ, thân người thẳng.'),
        _exercise('plank', 'Plank', 'Core', 3, '45-60 giây', 60, 'Core', 'Thở đều, không võng lưng.'),
      ]),
      _restDay(2, 'Nghỉ / đi bộ 7000-10000 bước'),
      _workoutDay(3, 'Full Body HIIT nhẹ', ['Toàn thân', 'Tim mạch'], 'Circuit 3-4 vòng, nghỉ ngắn, không phá form.', [
        _exercise('kettlebell_swing', 'Kettlebell Swing', 'Mông/Core', 4, '15', 60, 'Circuit', 'Dùng lực hông, không kéo bằng tay.'),
        _exercise('dumbbell_row', 'Dumbbell Row', 'Lưng', 4, '10 mỗi bên', 60, 'Circuit', 'Kéo khuỷu về hông, không xoay thân quá nhiều.'),
        _exercise('goblet_squat', 'Goblet Squat', 'Chân', 4, '12', 60, 'Circuit', 'Giữ ngực mở, gối theo mũi chân.'),
        _exercise('mountain_climber', 'Mountain Climber', 'Cardio/Core', 4, '30 giây', 45, 'HIIT nhẹ', 'Giữ vai trên cổ tay, thân không lắc nhiều.'),
      ]),
      _workoutDay(4, 'Upper phụ + Cardio', ['Lưng', 'Tay', 'Vai', 'Cardio'], 'Tập phụ nhóm thân trên, kết thúc bằng cardio ổn định.', [
        _exercise('seated_row', 'Seated Row', 'Lưng', 4, '10-12', 75, 'Pull', 'Ép bả vai cuối động tác.'),
        _exercise('incline_dumbbell_press', 'Incline Dumbbell Press', 'Ngực trên', 3, '10-12', 75, 'Push', 'Không để khuỷu mở quá rộng.'),
        _exercise('lateral_raise', 'Lateral Raise', 'Vai giữa', 3, '12-15', 60, 'Isolation', 'Nâng bằng vai, không giật người.'),
        _exercise('bike', 'Xe đạp', 'Cardio', 1, '20 phút', 30, 'Zone 2', 'Nhịp thở ổn định.'),
      ]),
      _restDay(5, 'Nghỉ chủ động / giãn cơ'),
      _restDay(6, 'Nghỉ hoàn toàn'),
    ];

    return WeeklyPlan(
      title: 'Giảm mỡ - 4 buổi/tuần',
      sessionsPerWeek: 4,
      overview: 'Kết hợp tạ và cardio để giữ cơ, tăng tiêu hao năng lượng và duy trì phục hồi.',
      days: days,
      restDayNames: _restNames(days),
      nutritionTips: _nutritionTips(profile),
    );
  }

  WeeklyPlan _weightGainPlan(UserProfile profile) {
    final days = <DailyWorkout>[
      _workoutDay(0, 'Upper Strength', ['Ngực', 'Lưng', 'Vai'], 'Tập nặng vừa phải, nghỉ đủ để tăng sức mạnh.', [
        _exercise('bench_press', 'Bench Press', 'Ngực', 4, '6-8', 120, 'Strength', 'Tăng tạ từ từ, giữ form chắc.'),
        _exercise('barbell_row', 'Barbell Row', 'Lưng', 4, '8-10', 120, 'Strength', 'Lưng trung lập, kéo về bụng dưới.'),
        _exercise('overhead_press', 'Overhead Press', 'Vai', 3, '6-8', 120, 'Strength', 'Siết bụng, đẩy thẳng qua đầu.'),
      ]),
      _restDay(1, 'Nghỉ / ăn đủ calo'),
      _workoutDay(2, 'Lower Strength', ['Chân', 'Mông'], 'Ưu tiên bài compound, không cardio quá nhiều.', [
        _exercise('squat', 'Back Squat', 'Chân/Mông', 4, '6-8', 150, 'Strength', 'Hạ sâu vừa khả năng, gối theo mũi chân.'),
        _exercise('romanian_deadlift', 'Romanian Deadlift', 'Đùi sau', 4, '8-10', 120, 'Hip hinge', 'Cảm nhận căng đùi sau, không cong lưng.'),
        _exercise('calf_raise', 'Standing Calf Raise', 'Bắp chân', 4, '12-15', 75, 'Isolation', 'Dừng 1 giây ở đỉnh.'),
      ]),
      _restDay(3, 'Nghỉ / ngủ đủ'),
      _workoutDay(4, 'Full Body Hypertrophy', ['Toàn thân'], 'Tập tăng cơ toàn thân, volume vừa đủ.', [
        _exercise('incline_dumbbell_press', 'Incline Dumbbell Press', 'Ngực trên', 3, '8-12', 90, 'Hypertrophy', 'Hạ chậm, đẩy mạnh.'),
        _exercise('lat_pulldown', 'Lat Pulldown', 'Xô', 3, '10-12', 90, 'Hypertrophy', 'Kéo khuỷu xuống, không giật người.'),
        _exercise('leg_press', 'Leg Press', 'Chân', 3, '10-12', 90, 'Hypertrophy', 'Không khóa gối.'),
        _exercise('biceps_curl', 'Biceps Curl', 'Tay trước', 3, '10-12', 60, 'Isolation', 'Cố định khuỷu, không đung đưa.'),
      ]),
      _restDay(5, 'Nghỉ chủ động'),
      _restDay(6, 'Nghỉ hoàn toàn'),
    ];

    return WeeklyPlan(
      title: 'Tăng cân - 3 buổi/tuần',
      sessionsPerWeek: 3,
      overview: 'Tập sức mạnh vừa đủ để kích thích cơ bắp, ưu tiên ăn dư calo và phục hồi.',
      days: days,
      restDayNames: _restNames(days),
      nutritionTips: _nutritionTips(profile),
    );
  }

  WeeklyPlan _muscleGainPlan(UserProfile profile) {
    final isAdvanced = profile.experienceLevel == ExperienceLevel.advanced;
    final days = <DailyWorkout>[
      _workoutDay(0, 'Push - Ngực/Vai/Tay sau', ['Ngực', 'Vai', 'Tay sau'], 'Progressive overload. Ghi lại mức tạ để tăng dần mỗi tuần.', [
        _exercise('bench_press', 'Bench Press', 'Ngực', 4, '6-10', 120, 'Compound', 'Giữ bả vai ổn định, thở ra khi đẩy.'),
        _exercise('incline_dumbbell_press', 'Incline Dumbbell Press', 'Ngực trên', 3, '8-12', 90, 'Hypertrophy', 'Hạ chậm 2 giây.'),
        _exercise('shoulder_press', 'Shoulder Press', 'Vai', 3, '8-10', 90, 'Compound', 'Không ưỡn lưng.'),
        _exercise('triceps_pushdown', 'Triceps Pushdown', 'Tay sau', 3, '10-15', 60, 'Isolation', 'Cố định khuỷu.'),
      ]),
      _workoutDay(1, 'Pull - Lưng/Tay trước', ['Lưng', 'Xô', 'Tay trước'], 'Tập kéo dọc + kéo ngang để phát triển lưng đều.', [
        _exercise('pullup', 'Pull-up / Assisted Pull-up', 'Xô', 4, '6-10', 120, 'Compound', 'Kéo ngực lên, không rướn cổ.'),
        _exercise('barbell_row', 'Barbell Row', 'Lưng giữa', 4, '8-10', 120, 'Compound', 'Giữ lưng trung lập.'),
        _exercise('face_pull', 'Face Pull', 'Vai sau', 3, '12-15', 60, 'Vai sau', 'Kéo dây về mặt, khuỷu mở.'),
        _exercise('biceps_curl', 'Biceps Curl', 'Tay trước', 3, '10-12', 60, 'Isolation', 'Không vung thân người.'),
      ]),
      _workoutDay(2, 'Legs - Chân/Mông', ['Đùi trước', 'Đùi sau', 'Mông', 'Bắp chân'], 'Compound đầu buổi, isolation cuối buổi.', [
        _exercise('squat', 'Back Squat', 'Đùi trước/Mông', 4, '6-10', 150, 'Compound', 'Gối theo mũi chân, thân ổn định.'),
        _exercise('romanian_deadlift', 'Romanian Deadlift', 'Đùi sau/Mông', 4, '8-10', 120, 'Hip hinge', 'Đẩy hông ra sau, lưng thẳng.'),
        _exercise('leg_curl', 'Leg Curl', 'Đùi sau', 3, '10-12', 75, 'Isolation', 'Co chậm, không bật tạ.'),
        _exercise('calf_raise', 'Calf Raise', 'Bắp chân', 4, '12-15', 60, 'Isolation', 'Giữ 1 giây trên đỉnh.'),
      ]),
      _restDay(3, 'Nghỉ / đi bộ nhẹ'),
      _workoutDay(4, 'Upper Hypertrophy', ['Ngực', 'Lưng', 'Vai', 'Tay'], 'Volume trung bình, cảm nhận cơ, không cần quá nặng.', [
        _exercise('incline_machine_press', 'Incline Machine Press', 'Ngực', 3, '10-12', 90, 'Hypertrophy', 'Căng ngực tốt, không khóa khuỷu.'),
        _exercise('seated_row', 'Seated Row', 'Lưng', 3, '10-12', 90, 'Hypertrophy', 'Ép bả vai.'),
        _exercise('lateral_raise', 'Lateral Raise', 'Vai giữa', 4, '12-20', 60, 'Isolation', 'Điều khiển tạ, không giật.'),
        _exercise('superset_arm', 'Superset Curl + Pushdown', 'Tay trước/Tay sau', 3, '12 + 12', 45, 'Superset', 'Làm 2 bài liên tiếp rồi mới nghỉ.'),
      ]),
      if (isAdvanced)
        _workoutDay(5, 'Lower Hypertrophy', ['Chân', 'Mông', 'Core'], 'Buổi phụ cho thân dưới, volume vừa phải.', [
          _exercise('front_squat', 'Front Squat', 'Đùi trước', 3, '8-10', 120, 'Hypertrophy', 'Giữ thân thẳng, khuỷu cao.'),
          _exercise('hip_thrust', 'Hip Thrust', 'Mông', 4, '8-12', 90, 'Glute focus', 'Khóa hông ở đỉnh, siết mông.'),
          _exercise('leg_extension', 'Leg Extension', 'Đùi trước', 3, '12-15', 60, 'Isolation', 'Không đá quá nhanh.'),
          _exercise('hanging_knee_raise', 'Hanging Knee Raise', 'Core', 3, '10-15', 60, 'Core', 'Không đung đưa người.'),
        ])
      else
        _restDay(5, 'Nghỉ chủ động'),
      _restDay(6, 'Nghỉ hoàn toàn'),
    ];

    return WeeklyPlan(
      title: isAdvanced ? 'Tăng cơ - 5 buổi/tuần' : 'Tăng cơ - 4 buổi/tuần',
      sessionsPerWeek: isAdvanced ? 5 : 4,
      overview: 'Chia nhóm cơ rõ ràng, theo dõi mức tạ và tăng dần khi hoàn thành đủ reps.',
      days: days,
      restDayNames: _restNames(days),
      nutritionTips: _nutritionTips(profile),
    );
  }

  WeeklyPlan _generalFitnessPlan(UserProfile profile) {
    final days = <DailyWorkout>[
      _workoutDay(0, 'Full Body Strength', ['Toàn thân'], 'Tập sức mạnh toàn thân, vừa sức.', [
        _exercise('goblet_squat', 'Goblet Squat', 'Chân', 3, '10-12', 75, 'Strength cơ bản', 'Form chắc, hạ chậm.'),
        _exercise('pushup', 'Push-up', 'Ngực', 3, '8-12', 75, 'Bodyweight', 'Giữ thân thẳng.'),
        _exercise('seated_row', 'Seated Row', 'Lưng', 3, '10-12', 75, 'Pull', 'Ép bả vai.'),
      ]),
      _restDay(1, 'Nghỉ / đi bộ'),
      _workoutDay(2, 'Cardio + Core', ['Tim mạch', 'Core'], 'Cardio ổn định kết hợp core.', [
        _exercise('bike', 'Xe đạp / chạy bộ nhẹ', 'Cardio', 1, '20-30 phút', 30, 'Zone 2', 'Giữ nhịp thở ổn định.'),
        _exercise('plank', 'Plank', 'Core', 3, '45 giây', 60, 'Core', 'Không võng lưng.'),
        _exercise('dead_bug', 'Dead Bug', 'Core', 3, '10 mỗi bên', 60, 'Core control', 'Di chuyển chậm.'),
      ]),
      _restDay(3, 'Nghỉ'),
      _workoutDay(4, 'Mobility + Full Body', ['Linh hoạt', 'Toàn thân'], 'Tập nhẹ, cải thiện vận động và sức khỏe chung.', [
        _exercise('walking_lunge', 'Walking Lunge', 'Chân/Mông', 3, '10 mỗi bên', 75, 'Unilateral', 'Giữ thăng bằng, bước có kiểm soát.'),
        _exercise('incline_pushup', 'Incline Push-up', 'Ngực', 3, '10-12', 75, 'Bodyweight', 'Giữ thân thẳng.'),
        _exercise('face_pull', 'Face Pull', 'Vai sau', 3, '12-15', 60, 'Posture', 'Kéo dây về mặt, không nhún vai.'),
      ]),
      _restDay(5, 'Nghỉ chủ động'),
      _restDay(6, 'Nghỉ hoàn toàn'),
    ];

    return WeeklyPlan(
      title: 'Sức khỏe tổng quát - 3 buổi/tuần',
      sessionsPerWeek: 3,
      overview: 'Cân bằng sức mạnh, tim mạch và phục hồi để duy trì thói quen lâu dài.',
      days: days,
      restDayNames: _restNames(days),
      nutritionTips: _nutritionTips(profile),
    );
  }

  DailyWorkout _workoutDay(
      int dayIndex,
      String title,
      List<String> muscleGroups,
      String method,
      List<WorkoutExercise> exercises,
      ) {
    return DailyWorkout(
      dayIndex: dayIndex,
      dayName: _days[dayIndex],
      title: title,
      muscleGroups: muscleGroups,
      trainingMethod: method,
      warmup: 'Khởi động 5-10 phút: xoay khớp, đi bộ nhẹ, 1-2 hiệp làm nóng.',
      cooldown: 'Giãn cơ nhẹ 5 phút, uống nước và ghi lại cảm nhận buổi tập.',
      estimatedMinutes: _estimateMinutes(exercises),
      exercises: exercises,
    );
  }

  DailyWorkout _restDay(int dayIndex, String title) {
    return DailyWorkout(
      dayIndex: dayIndex,
      dayName: _days[dayIndex],
      title: title,
      muscleGroups: const ['Phục hồi'],
      trainingMethod: 'Nghỉ ngơi, đi bộ nhẹ, giãn cơ hoặc ngủ đủ.',
      warmup: 'Không bắt buộc.',
      cooldown: 'Có thể giãn cơ 5-10 phút nếu thấy căng mỏi.',
      isRestDay: true,
      estimatedMinutes: 0,
      exercises: const [],
    );
  }

  WorkoutExercise _exercise(
      String id,
      String name,
      String muscleGroup,
      int sets,
      String reps,
      int restSeconds,
      String method,
      String instruction,
      ) {
    return WorkoutExercise(
      id: id,
      name: name,
      muscleGroup: muscleGroup,
      sets: sets,
      reps: reps,
      restSeconds: restSeconds,
      method: method,
      instruction: instruction,
    );
  }

  int _estimateMinutes(List<WorkoutExercise> exercises) {
    if (exercises.isEmpty) return 0;
    final totalSets = exercises.fold<int>(0, (sum, item) => sum + item.sets);
    return (10 + totalSets * 4).clamp(25, 80).toInt();
  }

  List<String> _restNames(List<DailyWorkout> days) {
    return days.where((day) => day.isRestDay).map((day) => day.dayName).toList();
  }

  List<String> _nutritionTips(UserProfile profile) {
    switch (profile.goal) {
      case FitnessGoal.fatLoss:
        return const [
          'Ăn thâm hụt nhẹ, không cắt calo quá sâu.',
          'Ưu tiên protein mỗi bữa để giữ cơ.',
          'Sau tập: protein nạc + carb vừa phải + rau.',
        ];
      case FitnessGoal.weightGain:
        return const [
          'Ăn dư calo đều đặn, tăng khẩu phần từ từ.',
          'Thêm bữa phụ như sữa, yến mạch, chuối, bơ đậu phộng.',
          'Sau tập: carb + protein để phục hồi và tăng cân.',
        ];
      case FitnessGoal.muscleGain:
        return const [
          'Dư calo nhẹ, protein 1.6-2.2g/kg cân nặng.',
          'Ăn carb quanh buổi tập để giữ hiệu suất.',
          'Sau tập: cơm/khoai/mì + thịt/cá/trứng/sữa.',
        ];
      case FitnessGoal.generalFitness:
        return const [
          'Ăn đa dạng, đủ nước, đủ rau và trái cây.',
          'Không bỏ bữa sau tập nếu buổi tập nặng.',
          'Giữ lịch sinh hoạt đều để phục hồi tốt.',
        ];
    }
  }
}
