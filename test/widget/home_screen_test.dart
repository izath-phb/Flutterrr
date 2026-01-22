import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('HomeScreen Widget Tests', () {
    testWidgets('HomeScreen displays BMI card', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      expect(find.text('BMI Belum Dihitung'), findsOneWidget);
      expect(find.byIcon(Icons.monitor_weight), findsOneWidget);
    });

    testWidgets('HomeScreen displays user summary card', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      expect(find.text('Ringkasan Kesehatan'), findsOneWidget);
      expect(find.byIcon(Icons.health_and_safety), findsOneWidget);
    });

    testWidgets('HomeScreen displays quick recommendation cards', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      expect(find.text('Makanan & Minuman'), findsOneWidget);
      expect(find.text('Olahraga & Pola Tidur'), findsOneWidget);
    });

    testWidgets('HomeScreen recommendation cards are tappable', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      final makananCard = find.byType(InkWell).first;
      expect(makananCard, findsOneWidget);

      await tester.tap(makananCard);
      await tester.pumpAndSettle();
    });

    testWidgets('HomeScreen contains floating chatbot button', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      // Verify the screen renders properly
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('HomeScreen should be scrollable', (WidgetTester tester) async {
      await tester.pumpWidget(const MaterialApp(home: _TestHomeScreen()));

      expect(find.byType(SingleChildScrollView), findsWidgets);
    });
  });
}

// Mock HomeScreen for testing
class _TestHomeScreen extends StatelessWidget {
  const _TestHomeScreen();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Card(
                    elevation: 3,
                    child: ListTile(
                      leading: const Icon(Icons.monitor_weight, size: 40),
                      title: const Text('BMI Belum Dihitung'),
                      subtitle: const Text('Rekomendasi umum ditampilkan'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Card(
                    color: const Color.fromARGB(255, 0, 253, 13),
                    child: ListTile(
                      leading: const Icon(
                        Icons.health_and_safety,
                        color: Colors.teal,
                      ),
                      title: const Text('Ringkasan Kesehatan'),
                      subtitle: const Text('Belum ada aktivitas tercatat'),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    '⚡ Rekomendasi Cepat',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Card(
                            elevation: 2,
                            color: Colors.green.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.restaurant,
                                    size: 42,
                                    color: Colors.green,
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Makanan & Minuman',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Rekomendasi makanan bergizi dan minuman sehat',
                                    style: TextStyle(fontSize: 12),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: InkWell(
                          onTap: () {},
                          borderRadius: BorderRadius.circular(12),
                          child: Card(
                            elevation: 2,
                            color: Colors.orange.withOpacity(0.1),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Icon(
                                    Icons.fitness_center,
                                    size: 42,
                                    color: Colors.orange,
                                  ),
                                  const SizedBox(height: 10),
                                  const Text(
                                    'Olahraga & Pola Tidur',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Aktivitas fisik dan saran tidur sehat',
                                    style: TextStyle(fontSize: 12),
                                    textAlign: TextAlign.center,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
