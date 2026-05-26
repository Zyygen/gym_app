enum Gender { male, female }
enum FitnessGoal { fatLoss, weightGain, muscleGain, generalFitness }
enum ExperienceLevel { beginner, intermediate, advanced }
enum UserRole { user, admin }
enum SubscriptionTier { free, premium }

// Extensions để lấy label Tiếng Việt hiển thị ra UI
extension GenderExtension on Gender {
  String get label => this == Gender.male ? 'Nam' : 'Nữ';
}

extension FitnessGoalExtension on FitnessGoal {
  String get label {
    switch (this) {
      case FitnessGoal.fatLoss: return 'Giảm mỡ';
      case FitnessGoal.weightGain: return 'Tăng cân';
      case FitnessGoal.muscleGain: return 'Tăng cơ';
      case FitnessGoal.generalFitness: return 'Sức khỏe';
    }
  }
}

extension ExperienceLevelExtension on ExperienceLevel {
  String get label {
    switch (this) {
      case ExperienceLevel.beginner: return 'Người mới';
      case ExperienceLevel.intermediate: return 'Trung bình';
      case ExperienceLevel.advanced: return 'Nâng cao';
    }
  }
}

class UserProfile {
  // --- Các trường dữ liệu cũ ---
  final String fullName;
  final String phoneNumber;
  final double weightKg;
  final double heightCm;
  final Gender gender;
  final int age;
  final FitnessGoal goal;
  final ExperienceLevel experienceLevel;

  // --- Các trường mới thêm cho SaaS ---
  final String uid;
  UserRole role;
  SubscriptionTier subscriptionTier;
  DateTime? subscriptionExpiry;

  UserProfile({
    required this.fullName,
    required this.phoneNumber,
    required this.weightKg,
    required this.heightCm,
    required this.gender,
    required this.age,
    required this.goal,
    required this.experienceLevel,
    this.uid = 'temp_id', // Tạm thời có giá trị mặc định để không lỗi code cũ
    this.role = UserRole.user,
    this.subscriptionTier = SubscriptionTier.free,
    this.subscriptionExpiry,
  });

  // Computed properties (Tính toán tự động)
  double get bmi => weightKg / ((heightCm / 100) * (heightCm / 100));

  String get bmiStatus {
    if (bmi < 18.5) return 'Thiếu cân';
    if (bmi < 25) return 'Bình thường';
    if (bmi < 30) return 'Thừa cân';
    return 'Béo phì';
  }

  bool get isPremiumActive {
    if (subscriptionTier == SubscriptionTier.premium) {
      if (subscriptionExpiry == null) return true;
      return subscriptionExpiry!.isAfter(DateTime.now());
    }
    return false;
  }
}