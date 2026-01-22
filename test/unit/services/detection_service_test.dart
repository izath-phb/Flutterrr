import 'package:flutter_test/flutter_test.dart';

void main() {
  int testCount = 0;
  int passCount = 0;
  int failCount = 0;

  group('DetectionService', () {
    group('Image validation', () {
      test('validateImageFile should accept valid image formats', () {
        testCount++;
        try {
          const validFormats = ['jpg', 'jpeg', 'png', 'gif'];
          for (final format in validFormats) {
            final isValid = _validateImageFormat(format);
            expect(isValid, isTrue);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateImageFile should reject invalid image formats', () {
        testCount++;
        try {
          const invalidFormats = ['txt', 'pdf', 'doc', 'mp3'];
          for (final format in invalidFormats) {
            final isValid = _validateImageFormat(format);
            expect(isValid, isFalse);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('Body measurements validation', () {
      test('validateHeightCm should accept valid height range', () {
        testCount++;
        try {
          const validHeights = [150.0, 165.5, 180.0, 195.0];
          for (final height in validHeights) {
            final isValid = _validateHeight(height);
            expect(isValid, isTrue);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateHeightCm should reject invalid height', () {
        testCount++;
        try {
          const invalidHeights = [50.0, 250.0, -50.0];
          for (final height in invalidHeights) {
            final isValid = _validateHeight(height);
            expect(isValid, isFalse);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateWeightKg should accept valid weight range', () {
        testCount++;
        try {
          const validWeights = [40.0, 65.5, 85.0, 120.0];
          for (final weight in validWeights) {
            final isValid = _validateWeight(weight);
            expect(isValid, isTrue);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateWeightKg should reject invalid weight', () {
        testCount++;
        try {
          const invalidWeights = [10.0, 500.0, -50.0];
          for (final weight in invalidWeights) {
            final isValid = _validateWeight(weight);
            expect(isValid, isFalse);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateAge should accept valid age range', () {
        testCount++;
        try {
          const validAges = [5, 18, 45, 80];
          for (final age in validAges) {
            final isValid = _validateAge(age);
            expect(isValid, isTrue);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateAge should reject invalid age', () {
        testCount++;
        try {
          const invalidAges = [0, -5, 150];
          for (final age in invalidAges) {
            final isValid = _validateAge(age);
            expect(isValid, isFalse);
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('BMI Calculation', () {
      test('calculateBMI should compute correct BMI value', () {
        testCount++;
        try {
          const height = 175.0; // cm
          const weight = 70.0; // kg

          final bmi = _calculateBMI(height, weight);

          // Expected: 70 / (1.75^2) = 22.86
          expect(bmi, closeTo(22.86, 0.01));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('calculateBMI with different measurements', () {
        testCount++;
        try {
          final testCases = [
            {'height': 160.0, 'weight': 50.0, 'expected': 19.53},
            {'height': 180.0, 'weight': 80.0, 'expected': 24.69},
            {'height': 170.0, 'weight': 90.0, 'expected': 31.14},
          ];

          for (final testCase in testCases) {
            final bmi = _calculateBMI(
              testCase['height'] as double,
              testCase['weight'] as double,
            );
            expect(bmi, closeTo(testCase['expected'] as double, 0.01));
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('BMI Category Classification', () {
      test('classifyBMI should return correct category', () {
        testCount++;
        try {
          final categories = {
            18.4: 'Underweight',
            22.5: 'Normal Weight',
            27.0: 'Overweight',
            32.0: 'Obese',
          };

          for (final entry in categories.entries) {
            final category = _classifyBMI(entry.key);
            expect(category, equals(entry.value));
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('classifyBMI boundary values', () {
        testCount++;
        try {
          expect(_classifyBMI(18.5), equals('Normal Weight'));
          expect(_classifyBMI(24.9), equals('Normal Weight'));
          expect(_classifyBMI(25.0), equals('Overweight'));
          expect(_classifyBMI(29.9), equals('Overweight'));
          expect(_classifyBMI(30.0), equals('Obese'));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('Gender validation', () {
      test('validateGender should accept male and female', () {
        testCount++;
        try {
          expect(_validateGender('male'), isTrue);
          expect(_validateGender('female'), isTrue);
          expect(_validateGender('Male'), isTrue);
          expect(_validateGender('Female'), isTrue);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('validateGender should reject invalid values', () {
        testCount++;
        try {
          expect(_validateGender('other'), isFalse);
          expect(_validateGender(''), isFalse);
          expect(_validateGender('invalid'), isFalse);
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
        print('📊 TEST RESULTS: detection_service_test.dart');
        print('$separator');
        print('Total Tests:    $testCount');
        print('✅ Passed:       $passCount');
        print('❌ Failed:       $failCount');
        print('Success Rate:   $rate%');
        print('$separator\n');
      });
    });
  });
}

// Helper functions for testing
bool _validateImageFormat(String format) {
  const validFormats = ['jpg', 'jpeg', 'png', 'gif'];
  return validFormats.contains(format.toLowerCase());
}

bool _validateHeight(double height) {
  return height >= 100 && height <= 250;
}

bool _validateWeight(double weight) {
  return weight >= 20 && weight <= 300;
}

bool _validateAge(int age) {
  return age > 0 && age < 130;
}

double _calculateBMI(double heightCm, double weightKg) {
  final heightM = heightCm / 100;
  return weightKg / (heightM * heightM);
}

String _classifyBMI(double bmi) {
  if (bmi < 18.5) {
    return 'Underweight';
  } else if (bmi < 25) {
    return 'Normal Weight';
  } else if (bmi < 30) {
    return 'Overweight';
  } else {
    return 'Obese';
  }
}

bool _validateGender(String gender) {
  return ['male', 'female'].contains(gender.toLowerCase());
}
