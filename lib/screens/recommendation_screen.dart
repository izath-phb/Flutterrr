import 'package:flutter/material.dart';
import '../data/food_data.dart';
import '../data/user_state.dart';

class RecommendationScreen extends StatelessWidget {
  const RecommendationScreen({super.key});

  // ================= ICON OLAHRAGA =================
  IconData _getExerciseIcon(String name) {
    switch (name.toLowerCase()) {
      case 'jalan kaki':
        return Icons.directions_walk;
      case 'lari':
        return Icons.directions_run;
      case 'push-up':
        return Icons.fitness_center;
      case 'bersepeda':
        return Icons.directions_bike;
      case 'yoga':
        return Icons.self_improvement;
      default:
        return Icons.sports;
    }
  }

  Color _getExerciseColor(String name) {
    switch (name.toLowerCase()) {
      case 'jalan kaki':
        return Colors.green;
      case 'lari':
        return Colors.red;
      case 'push-up':
        return Colors.orange;
      case 'bersepeda':
        return Colors.blue;
      case 'yoga':
        return Colors.purple;
      default:
        return Colors.teal;
    }
  }

  // ================= REKOMENDASI OLAHRAGA =================
  String _exerciseRecommendation(String bmi) {
    switch (bmi) {
      case 'kurus':
        return 'Olahraga ringan–sedang\n20–30 menit, 3–4x/minggu';
      case 'normal':
        return 'Olahraga rutin\n30 menit, 4–5x/minggu';
      case 'overweight':
        return 'Fokus kardio ringan–sedang\n30–45 menit, 5x/minggu';
      case 'obesitas':
        return 'Olahraga intensitas ringan\n20–30 menit, 5x/minggu';
      default:
        return 'Olahraga sesuai kemampuan tubuh';
    }
  }

  @override
  Widget build(BuildContext context) {
    final bmiStatus = UserState.bmiCategory ?? 'normal';

    final activities = FoodData.exercises
        .where((e) => e.suitableFor.contains(bmiStatus))
        .toList();

    final sleeps = FoodData.sleepPatterns
        .where((s) => s.suitableFor.contains(bmiStatus))
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Aktivitas & Pola Hidup'),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // ================= HEADER =================
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Colors.green, Colors.teal],
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Text(
              'Rekomendasi Gaya Hidup Sehat\nBerdasarkan BMI Anda',
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 24),

          // ================= AKTIVITAS OLAHRAGA =================
          const Text(
            '🏃 Aktivitas & Olahraga',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          ...activities.map((activity) {
            final iconColor = _getExerciseColor(activity.name);

            return Card(
              elevation: 4,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: iconColor.withOpacity(0.15),
                  child: Icon(
                    _getExerciseIcon(activity.name),
                    color: iconColor,
                  ),
                ),
                title: Text(
                  activity.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  '${activity.caloriesPerMinute} kcal/menit\n'
                  '${activity.description}\n\n'
                  '📌 ${_exerciseRecommendation(bmiStatus)}',
                ),
                isThreeLine: true,
                onTap: () {
                  UserState.saveActivity(activity.name);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${activity.name} disimpan'),
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                },
              ),
            );
          }),

          const SizedBox(height: 24),

          // ================= POLA TIDUR =================
          const Text(
            '😴 Pola Tidur Sehat',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 12),

          ...sleeps.map(
            (sleep) => Card(
              color: const Color.fromARGB(255, 12, 154, 255),
              elevation: 3,
              margin: const EdgeInsets.only(bottom: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: const Color.fromARGB(255, 5, 138, 248),
                  child: const Icon(
                    Icons.bedtime,
                    color: Color.fromARGB(255, 103, 185, 252),
                  ),
                ),
                title: Text(
                  sleep.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text('${sleep.duration}\n${sleep.description}'),
                isThreeLine: true,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
