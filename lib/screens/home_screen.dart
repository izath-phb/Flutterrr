import 'package:flutter/material.dart';
import '../data/user_state.dart';
import 'recommendation_makanan.dart';
import 'recommendation_screen.dart';
import '../widgets/floating_chatbot.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // ================= MAIN CONTENT =================
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildBMICard(),
                  const SizedBox(height: 24),
                  _buildUserSummary(),
                  const SizedBox(height: 24),

                  const Text(
                    '⚡ Rekomendasi Cepat',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  Row(
                    children: [
                      Expanded(
                        child: _quickCard(
                          icon: Icons.restaurant,
                          title: 'Makanan & Minuman',
                          description:
                              'Rekomendasi makanan bergizi dan minuman sehat',
                          color: Colors.green,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const RecommendationMakananScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _quickCard(
                          icon: Icons.fitness_center,
                          title: 'Olahraga & Pola Tidur',
                          description: 'Aktivitas fisik dan saran tidur sehat',
                          color: Colors.orange,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const RecommendationScreen(),
                              ),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // ================= CHATBOT FLOATING =================
          FloatingChatbot(
            onTap: () {
              Navigator.pushNamed(context, '/chatbot');
            },
          ),
        ],
      ),
    );
  }

  Widget _buildBMICard() {
    return Card(
      elevation: 3,
      child: ListTile(
        leading: const Icon(Icons.monitor_weight, size: 40),
        title: Text(
          UserState.bmi == null
              ? 'BMI Belum Dihitung'
              : 'BMI: ${UserState.bmi!.toStringAsFixed(1)}',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          UserState.bmiCategory == null
              ? 'Rekomendasi umum ditampilkan'
              : 'Status Gizi: ${UserState.bmiCategory}',
        ),
      ),
    );
  }

  Widget _buildUserSummary() {
    return Card(
      color: const Color.fromARGB(255, 0, 253, 13),
      child: ListTile(
        leading: const Icon(Icons.health_and_safety, color: Colors.teal),
        title: const Text(
          'Ringkasan Kesehatan',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          UserState.lastActivity == null
              ? 'Belum ada aktivitas tercatat'
              : 'Aktivitas terakhir: ${UserState.lastActivity}',
        ),
      ),
    );
  }

  Widget _quickCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Card(
        elevation: 2,
        color: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 42, color: color),
              const SizedBox(height: 10),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                description,
                style: const TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
