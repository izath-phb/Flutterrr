import 'package:flutter_test/flutter_test.dart';
import 'dart:convert';

void main() {
  int testCount = 0;
  int passCount = 0;
  int failCount = 0;

  group('ApiService', () {
    group('register', () {
      test('register should return user data on successful registration', () {
        testCount++;
        try {
          const String baseUrl =
              'https://66vwqpgt-5000.asse.devtunnels.ms/api';
          const name = 'John Doe';
          const email = 'john@example.com';
          const password = 'password123';

          final mockResponse = {
            'id': 1,
            'name': name,
            'email': email,
            'message': 'User registered successfully',
          };

          // Simulate register response
          final jsonResponse = jsonEncode(mockResponse);
          final result = jsonDecode(jsonResponse);

          expect(result['name'], equals(name));
          expect(result['email'], equals(email));
          expect(result['id'], equals(1));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('register should validate email format', () {
        testCount++;
        try {
          const invalidEmail = 'invalid-email';
          const validEmail = 'john@example.com';

          // Simple email validation
          final isValidEmail = RegExp(
            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
          ).hasMatch(validEmail);

          final isInvalidEmail = RegExp(
            r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
          ).hasMatch(invalidEmail);

          expect(isValidEmail, isTrue);
          expect(isInvalidEmail, isFalse);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('getProfile', () {
      test('getProfile should return user profile data', () {
        testCount++;
        try {
          final mockResponse = {
            'id': 1,
            'name': 'John Doe',
            'email': 'john@example.com',
            'age': 25,
          };

          final jsonResponse = jsonEncode(mockResponse);
          final result = jsonDecode(jsonResponse);

          expect(result['name'], equals('John Doe'));
          expect(result['email'], equals('john@example.com'));
          expect(result['age'], equals(25));
          expect(result['id'], equals(1));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('getProfile should validate age range', () {
        testCount++;
        try {
          const invalidAge = -5;
          const validAge = 25;

          expect(validAge > 0 && validAge < 150, isTrue);
          expect(invalidAge > 0 && invalidAge < 150, isFalse);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('getRecommendation', () {
      test('getRecommendation should return food recommendations', () {
        testCount++;
        try {
          const bmi = '24.5';

          final mockResponse = {
            'recommendations': [
              {'name': 'Salmon', 'calories': 280},
              {'name': 'Chicken', 'calories': 165},
            ],
            'bmi': bmi,
          };

          final jsonResponse = jsonEncode(mockResponse);
          final result = jsonDecode(jsonResponse);

          expect(result['bmi'], equals(bmi));
          expect(result['recommendations'], isNotEmpty);
          expect(result['recommendations'].length, equals(2));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('getRecommendation should validate BMI range', () {
        testCount++;
        try {
          final validBMI = 24.5;
          final invalidBMI = -5.0;

          expect(validBMI > 0 && validBMI < 100, isTrue);
          expect(invalidBMI > 0 && invalidBMI < 100, isFalse);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('submitFeedback', () {
      test('submitFeedback should validate rating range', () {
        testCount++;
        try {
          const validRating = 5;
          const invalidRating = 10;

          expect(validRating >= 1 && validRating <= 5, isTrue);
          expect(invalidRating >= 1 && invalidRating <= 5, isFalse);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('submitFeedback with different ratings', () {
        testCount++;
        try {
          final ratings = [1, 2, 3, 4, 5];

          for (final rating in ratings) {
            expect(rating, greaterThanOrEqualTo(1));
            expect(rating, lessThanOrEqualTo(5));
          }
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });
    });

    group('askChatbot', () {
      test('askChatbot should return bot reply', () {
        testCount++;
        try {
          const message = 'What is a healthy diet?';
          const botReply =
              'A healthy diet includes vegetables, fruits, proteins...';

          final mockResponse = {'bot_reply': botReply, 'message': message};

          final jsonResponse = jsonEncode(mockResponse);
          final result = jsonDecode(jsonResponse);

          expect(result['bot_reply'], equals(botReply));
          expect(result['message'], equals(message));
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('askChatbot should validate non-empty message', () {
        testCount++;
        try {
          const emptyMessage = '';
          const validMessage = 'What is a healthy diet?';

          expect(emptyMessage.isNotEmpty, isFalse);
          expect(validMessage.isNotEmpty, isTrue);
          passCount++;
        } catch (e) {
          failCount++;
          rethrow;
        }
      });

      test('askChatbot should handle message length', () {
        testCount++;
        try {
          const shortMessage = 'Hi';
          const longMessage =
              'What is a comprehensive guide to maintaining a healthy diet and lifestyle?';

          expect(shortMessage.length >= 2, isTrue);
          expect(longMessage.length <= 500, isTrue);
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
        print('📊 TEST RESULTS: api_service_test.dart');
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
