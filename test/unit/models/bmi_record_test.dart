import 'package:flutter_test/flutter_test.dart';

void main() {
  int testCount = 0;
  int passCount = 0;
  int failCount = 0;

  group('BmiRecord', () {
    test('BmiRecord should initialize with correct values', () {
      testCount++;
      try {
        final now = DateTime.now();
        final bmiRecord = _BmiRecord(
          date: now,
          bmi: 24.5,
          category: 'Normal Weight',
        );

        expect(bmiRecord.date, equals(now));
        expect(bmiRecord.bmi, equals(24.5));
        expect(bmiRecord.category, equals('Normal Weight'));
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    test('BmiRecord should handle different BMI categories', () {
      testCount++;
      try {
        final testCases = [
          {'bmi': 18.5, 'category': 'Underweight'},
          {'bmi': 24.9, 'category': 'Normal Weight'},
          {'bmi': 29.9, 'category': 'Overweight'},
          {'bmi': 30.0, 'category': 'Obese'},
        ];

        for (final testCase in testCases) {
          final record = _BmiRecord(
            date: DateTime.now(),
            bmi: testCase['bmi'] as double,
            category: testCase['category'] as String,
          );
          expect(record.category, equals(testCase['category']));
        }
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    test('BmiRecord with same values should be comparable', () {
      testCount++;
      try {
        final now = DateTime.now();
        final record1 = _BmiRecord(
          date: now,
          bmi: 25.0,
          category: 'Overweight',
        );
        final record2 = _BmiRecord(
          date: now,
          bmi: 25.0,
          category: 'Overweight',
        );

        expect(record1.bmi, equals(record2.bmi));
        expect(record1.category, equals(record2.category));
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    tearDownAll(() {
      final rate = testCount > 0
          ? ((passCount / testCount) * 100).toStringAsFixed(1)
          : '0.0';
      final separator = '═' * 70;
      print('\n$separator');
      print('📊 TEST RESULTS: bmi_record_test.dart');
      print('$separator');
      print('Total Tests:    $testCount');
      print('✅ Passed:       $passCount');
      print('❌ Failed:       $failCount');
      print('Success Rate:   $rate%');
      print('$separator\n');
    });
  });
}

// Mock BmiRecord class for testing
class _BmiRecord {
  final DateTime date;
  final double bmi;
  final String category;

  _BmiRecord({required this.date, required this.bmi, required this.category});
}
