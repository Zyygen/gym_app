// lib/services/nutrition_service.dart

import '../models/nutrition_model.dart';
import '../models/user_profile.dart';
import '../utils/gym_calculator.dart';

class NutritionService {
  NutritionAdvice buildAdvice(UserProfile profile) {
    final calories = GymCalculator.targetCalories(profile).round();
    final proteinMin = GymCalculator.proteinMin(profile).round();
    final proteinMax = GymCalculator.proteinMax(profile).round();

    switch (profile.goal) {
      case FitnessGoal.fatLoss:
        return NutritionAdvice(
          caloriesHint: 'Mục tiêu khoảng $calories kcal/ngày, thâm hụt nhẹ để giảm mỡ bền vững.',
          macroHint: 'Protein khoảng $proteinMin-$proteinMax g/ngày, carb vừa phải, tăng rau và nước.',
          afterWorkoutMeals: const [
            'Cơm vừa + ức gà/cá + rau xanh',
            'Khoai lang + trứng + sữa chua không đường',
            'Sinh tố whey/sữa ít béo + chuối nếu cần bữa nhanh',
          ],
          dailyRules: const [
            'Không bỏ protein sau tập.',
            'Hạn chế nước ngọt, đồ chiên và snack nhiều calo.',
            'Đi bộ thêm trong ngày để tăng tiêu hao.',
          ],
        );
      case FitnessGoal.weightGain:
        return NutritionAdvice(
          caloriesHint: 'Mục tiêu khoảng $calories kcal/ngày, dư calo để tăng cân từ từ.',
          macroHint: 'Protein khoảng $proteinMin-$proteinMax g/ngày, tăng carb và chất béo tốt.',
          afterWorkoutMeals: const [
            'Cơm nhiều hơn + thịt/cá/trứng + rau',
            'Yến mạch + sữa + chuối + bơ đậu phộng',
            'Bánh mì nguyên cám + trứng + sữa',
          ],
          dailyRules: const [
            'Ăn thêm 1 bữa phụ nếu khó tăng cân.',
            'Không cardio quá nhiều sau buổi tập nặng.',
            'Theo dõi cân nặng 1-2 lần/tuần.',
          ],
        );
      case FitnessGoal.muscleGain:
        return NutritionAdvice(
          caloriesHint: 'Mục tiêu khoảng $calories kcal/ngày, dư nhẹ để tăng cơ hạn chế mỡ.',
          macroHint: 'Protein khoảng $proteinMin-$proteinMax g/ngày, carb quanh thời điểm tập.',
          afterWorkoutMeals: const [
            'Cơm + bò/gà/cá + rau + trái cây',
            'Mì/pasta + thịt nạc + rau',
            'Whey/sữa + chuối, sau đó ăn bữa chính trong 1-2 giờ',
          ],
          dailyRules: const [
            'Ưu tiên progressive overload và ngủ đủ.',
            'Không để thiếu carb kéo dài làm giảm hiệu suất.',
            'Ghi lại cân nặng và mức tạ để điều chỉnh calo.',
          ],
        );
      case FitnessGoal.generalFitness:
        return NutritionAdvice(
          caloriesHint: 'Mục tiêu khoảng $calories kcal/ngày để duy trì sức khỏe và hiệu suất.',
          macroHint: 'Protein khoảng $proteinMin-$proteinMax g/ngày, ăn đa dạng thực phẩm.',
          afterWorkoutMeals: const [
            'Cơm/khoai + thịt/cá/đậu phụ + rau',
            'Sữa chua + trái cây + hạt',
            'Bữa chính cân bằng trong 1-2 giờ sau tập',
          ],
          dailyRules: const [
            'Uống đủ nước trong ngày.',
            'Ăn đủ rau, trái cây và nguồn đạm chất lượng.',
            'Duy trì lịch tập đều hơn là tập quá sức.',
          ],
        );
    }
  }
}
