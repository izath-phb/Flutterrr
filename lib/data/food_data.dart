import '../models/food_recommendation.dart';

/// =======================
/// MODEL POLA TIDUR
/// =======================
class SleepRecommendation {
  final String title;
  final String duration;
  final String description;
  final List<String> suitableFor;

  const SleepRecommendation({
    required this.title,
    required this.duration,
    required this.description,
    required this.suitableFor,
  });
}

class FoodData {
  /// =======================
  /// DATA MAKANAN
  /// =======================
  static const List<FoodItem> foods = [
    // ===== LOW CALORIE =====
    FoodItem(
      name: 'Bayam Rebus',
      caloriesPer100g: 23,
      protein: 2.9,
      carbs: 3.6,
      fat: 0.4,
      category: 'low_calorie',
      mealType: 'lunch',
      suitableFor: ['normal', 'overweight', 'obesitas'],
    ),
    FoodItem(
      name: 'Tomat Segar',
      caloriesPer100g: 18,
      protein: 0.9,
      carbs: 3.9,
      fat: 0.2,
      category: 'low_calorie',
      mealType: 'snack',
      suitableFor: ['normal', 'overweight', 'obesitas', 'kurus'],
    ),

    // ===== BALANCED =====
    FoodItem(
      name: 'Ayam Dada Rebus',
      caloriesPer100g: 165,
      protein: 31,
      carbs: 0,
      fat: 3.6,
      category: 'balanced',
      mealType: 'lunch',
      suitableFor: ['normal', 'overweight', 'kurus'],
    ),
    FoodItem(
      name: 'Nasi Merah',
      caloriesPer100g: 111,
      protein: 2.7,
      carbs: 23,
      fat: 0.9,
      category: 'balanced',
      mealType: 'lunch',
      suitableFor: ['normal', 'overweight', 'kurus'],
    ),

    // ===== HIGH CALORIE =====
    FoodItem(
      name: 'Almond',
      caloriesPer100g: 579,
      protein: 21.2,
      carbs: 21.6,
      fat: 49.9,
      category: 'high_calorie',
      mealType: 'snack',
      suitableFor: ['normal', 'kurus'],
    ),
    FoodItem(
      name: 'Alpukat',
      caloriesPer100g: 160,
      protein: 2,
      carbs: 8.5,
      fat: 14.7,
      category: 'high_calorie',
      mealType: 'snack',
      suitableFor: ['normal', 'kurus'],
    ),
  ];

  /// =======================
  /// DATA OLAHRAGA
  /// =======================
  static const List<ExerciseItem> exercises = [
    ExerciseItem(
      name: 'Jalan Kaki',
      type: 'cardio',
      caloriesPerMinute: 3.3,
      description:
          'Aktivitas ringan untuk membakar kalori dan menjaga kesehatan jantung',
      suitableFor: ['normal', 'overweight', 'obesitas', 'kurus'],
    ),
    ExerciseItem(
      name: 'Lari',
      type: 'cardio',
      caloriesPerMinute: 8.3,
      description: 'Olahraga kardio intensitas sedang hingga tinggi',
      suitableFor: ['normal', 'overweight', 'kurus'],
    ),
    ExerciseItem(
      name: 'Push-up',
      type: 'strength',
      caloriesPerMinute: 7,
      description: 'Latihan kekuatan untuk otot dada dan lengan',
      suitableFor: ['normal', 'overweight', 'kurus'],
    ),
  ];

  /// =======================
  /// DATA POLA TIDUR
  /// =======================
  static const List<SleepRecommendation> sleepPatterns = [
    SleepRecommendation(
      title: 'Tidur Teratur',
      duration: '7 – 9 Jam',
      description: 'Tidur dan bangun pada jam yang sama setiap hari',
      suitableFor: ['normal', 'overweight', 'obesitas', 'kurus'],
    ),
    SleepRecommendation(
      title: 'Tidur Lebih Awal',
      duration: '22.00 – 05.00',
      description: 'Membantu pemulihan tubuh dan metabolisme',
      suitableFor: ['overweight', 'obesitas'],
    ),
    SleepRecommendation(
      title: 'Hindari Begadang',
      duration: 'Minimal 7 Jam',
      description: 'Kurang tidur dapat memicu kenaikan berat badan',
      suitableFor: ['overweight', 'obesitas'],
    ),
    SleepRecommendation(
      title: 'Tidur Berkualitas',
      duration: '8 Jam',
      description: 'Tidur nyenyak untuk meningkatkan energi dan fokus',
      suitableFor: ['kurus', 'normal'],
    ),
  ];

  /// =======================
  /// HELPER FUNCTION
  /// =======================
  static List<FoodItem> getFoodsByCategory(String category, String bmiStatus) {
    return foods
        .where(
          (food) =>
              food.category == category &&
              food.suitableFor.contains(bmiStatus.toLowerCase()),
        )
        .toList();
  }
}