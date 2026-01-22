import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class DetectionMakananScreen extends StatefulWidget {
  final String foodName;
  final double portion;
  final double calories;

  const DetectionMakananScreen({
    super.key,
    required this.foodName,
    required this.portion,
    required this.calories,
  });

  @override
  State<DetectionMakananScreen> createState() => _DetectionMakananScreenState();
}

class _DetectionMakananScreenState extends State<DetectionMakananScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  String _getCategory() {
    if (widget.calories < 300) return 'Rendah Kalori';
    if (widget.calories < 600) return 'Sedang';
    return 'Tinggi Kalori';
  }

  Color _getCategoryColor() {
    switch (_getCategory()) {
      case 'Rendah Kalori':
        return const Color(0xFF00BFA5);
      case 'Sedang':
        return const Color(0xFFFFC107);
      case 'Tinggi Kalori':
        return const Color(0xFFF44336);
      default:
        return const Color(0xFF00BFA5);
    }
  }

  String _getRecommendation() {
    switch (_getCategory()) {
      case 'Rendah Kalori':
        return 'Cocok untuk diet dan makan malam ringan 🌱';
      case 'Sedang':
        return 'Baik sebagai makanan utama, perhatikan aktivitas harian ⚖️';
      case 'Tinggi Kalori':
        return 'Konsumsi secukupnya dan imbangi dengan olahraga 🔥';
      default:
        return 'Pola makan seimbang disarankan';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF0D7377), Color(0xFF212121)],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  const Text(
                    'Hasil Analisis Makanan',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 30),

                  // CARD UTAMA
                  Card(
                    color: _getCategoryColor(),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    elevation: 8,
                    child: Padding(
                      padding: const EdgeInsets.all(30),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.fastfood,
                            size: 60,
                            color: Colors.white,
                          ),
                          const SizedBox(height: 20),
                          Text(
                            widget.foodName,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            '${widget.calories.toStringAsFixed(0)} kcal',
                            style: const TextStyle(
                              fontSize: 36,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          Text(
                            _getCategory(),
                            style: const TextStyle(
                              fontSize: 18,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // PROGRESS KALORI
                  CircularPercentIndicator(
                    radius: 80,
                    lineWidth: 12,
                    percent: (widget.calories / 800).clamp(0.0, 1.0),
                    center: Text(
                      '${(widget.calories / 800 * 100).toInt()}%',
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    progressColor: _getCategoryColor(),
                    backgroundColor: Colors.grey[700]!,
                    circularStrokeCap: CircularStrokeCap.round,
                  ),

                  const SizedBox(height: 30),

                  // DETAIL
                  Card(
                    color: Colors.grey[900],
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(
                            Icons.scale,
                            color: Color(0xFF00BFA5),
                          ),
                          title: const Text(
                            'Porsi',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            '${widget.portion} gram',
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                        const Divider(color: Colors.grey),
                        ListTile(
                          leading: const Icon(
                            Icons.lightbulb,
                            color: Color(0xFF00BFA5),
                          ),
                          title: const Text(
                            'Rekomendasi',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Text(
                            _getRecommendation(),
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
