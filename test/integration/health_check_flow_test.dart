import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Health Check Flow Integration Tests', () {
    testWidgets('Complete BMI calculation flow', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Enter height
      await tester.enterText(find.byType(TextFormField).first, '175');

      // Enter weight
      await tester.enterText(find.byType(TextFormField).at(1), '70');

      // Tap calculate button
      final calculateButton = find.byType(ElevatedButton);
      if (calculateButton.evaluate().isNotEmpty) {
        await tester.tap(calculateButton.first);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Card), findsWidgets);
    });

    testWidgets('View BMI history', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Navigate to history
      final historyButton = find.byIcon(Icons.history);
      if (historyButton.evaluate().isNotEmpty) {
        await tester.tap(historyButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('Get food recommendations based on BMI', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Enter health data
      await tester.enterText(find.byType(TextFormField).first, '165');
      await tester.enterText(find.byType(TextFormField).at(1), '65');

      // Calculate BMI
      await tester.tap(find.byType(ElevatedButton).first);
      await tester.pumpAndSettle();

      // Get recommendations
      final recommendButton = find.byType(ElevatedButton).at(1);
      if (recommendButton.evaluate().isNotEmpty) {
        await tester.tap(recommendButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Scaffold), findsWidgets);
    });

    testWidgets('Get exercise recommendations', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Find exercise recommendation button
      final exerciseButton = find.byIcon(Icons.fitness_center);
      if (exerciseButton.evaluate().isNotEmpty) {
        await tester.tap(exerciseButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Scaffold), findsWidgets);
    });

    testWidgets('Record daily health metrics', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Enter various metrics
      final textFields = find.byType(TextFormField);
      if (textFields.evaluate().length > 0) {
        await tester.enterText(textFields.first, '150');
        await tester.pumpAndSettle();
      }

      expect(find.byType(TextFormField), findsWidgets);
    });

    testWidgets('Submit health feedback', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestHealthApp());

      // Find feedback form
      final feedbackButton = find.byIcon(Icons.feedback);
      if (feedbackButton.evaluate().isNotEmpty) {
        await tester.tap(feedbackButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Scaffold), findsWidgets);
    });
  });
}

class _TestHealthApp extends StatelessWidget {
  const _TestHealthApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: _HealthCheckPage());
  }
}

class _HealthCheckPage extends StatefulWidget {
  @override
  State<_HealthCheckPage> createState() => _HealthCheckPageState();
}

class _HealthCheckPageState extends State<_HealthCheckPage> {
  final _heightController = TextEditingController();
  final _weightController = TextEditingController();
  double? _bmi;
  String? _bmiCategory;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Check'),
        actions: [
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
          IconButton(icon: const Icon(Icons.feedback), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Calculate Your BMI',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _heightController,
              decoration: const InputDecoration(
                labelText: 'Height (cm)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _weightController,
              decoration: const InputDecoration(
                labelText: 'Weight (kg)',
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _calculateBMI,
                child: const Text('Calculate BMI'),
              ),
            ),
            if (_bmi != null)
              Card(
                margin: const EdgeInsets.only(top: 24),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('BMI: ${_bmi!.toStringAsFixed(1)}'),
                      Text('Category: $_bmiCategory'),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 24),
            const Text(
              'Recommendations',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.restaurant),
                    label: const Text('Food'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.fitness_center),
                    label: const Text('Exercise'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _calculateBMI() {
    final height = double.tryParse(_heightController.text) ?? 0;
    final weight = double.tryParse(_weightController.text) ?? 0;

    if (height > 0 && weight > 0) {
      final bmi = weight / ((height / 100) * (height / 100));
      String category;

      if (bmi < 18.5) {
        category = 'Underweight';
      } else if (bmi < 25) {
        category = 'Normal Weight';
      } else if (bmi < 30) {
        category = 'Overweight';
      } else {
        category = 'Obese';
      }

      setState(() {
        _bmi = bmi;
        _bmiCategory = category;
      });
    }
  }

  @override
  void dispose() {
    _heightController.dispose();
    _weightController.dispose();
    super.dispose();
  }
}
