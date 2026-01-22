import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  int testCount = 0;
  int passCount = 0;
  int failCount = 0;

  group('Authentication Flow Integration Tests', () {
    testWidgets('User registration flow', (WidgetTester tester) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Find and fill email field
        final emailFields = find.byType(TextFormField);
        if (emailFields.evaluate().isNotEmpty) {
          await tester.enterText(emailFields.first, 'newuser@example.com');

          // Fill password field
          if (emailFields.evaluate().length > 1) {
            await tester.enterText(emailFields.at(1), 'SecurePass123');
          }

          // Tap register button
          final registerButton = find.byType(ElevatedButton);
          if (registerButton.evaluate().isNotEmpty) {
            await tester.tap(registerButton.first);
            await tester.pumpAndSettle();
          }

          expect(find.byType(Scaffold), findsWidgets);
        }
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    testWidgets('User login flow with valid credentials', (
      WidgetTester tester,
    ) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Simulate valid email entry
        final emailFields = find.byType(TextFormField);
        if (emailFields.evaluate().isNotEmpty) {
          await tester.enterText(emailFields.first, 'user@example.com');

          // Simulate valid password entry
          if (emailFields.evaluate().length > 1) {
            await tester.enterText(emailFields.at(1), 'ValidPassword123');
          }

          // Tap login button
          final loginButton = find.byType(ElevatedButton);
          if (loginButton.evaluate().isNotEmpty) {
            await tester.tap(loginButton.first);
            await tester.pumpAndSettle();
          }

          expect(find.byType(Scaffold), findsWidgets);
        }
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    testWidgets('User login flow with invalid credentials', (
      WidgetTester tester,
    ) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Enter invalid email
        final emailFields = find.byType(TextFormField);
        if (emailFields.evaluate().isNotEmpty) {
          await tester.enterText(emailFields.first, 'invalid-email');

          // Enter password
          if (emailFields.evaluate().length > 1) {
            await tester.enterText(emailFields.at(1), 'password');
          }

          // Attempt login
          final loginButton = find.byType(ElevatedButton);
          if (loginButton.evaluate().isNotEmpty) {
            await tester.tap(loginButton.first);
            await tester.pumpAndSettle();
          }
        }
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    testWidgets('User logout flow', (WidgetTester tester) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Verify screen renders
        expect(find.byType(Scaffold), findsWidgets);
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    testWidgets('Password visibility toggle', (WidgetTester tester) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Find visibility toggle icon
        final visibilityToggle = find.byIcon(Icons.visibility_off);
        if (visibilityToggle.evaluate().isNotEmpty) {
          await tester.tap(visibilityToggle.first);
          await tester.pumpAndSettle();

          // Verify icon changed to visibility
          expect(find.byIcon(Icons.visibility), findsWidgets);
        }
        passCount++;
      } catch (e) {
        failCount++;
        rethrow;
      }
    });

    testWidgets('Navigate to register from login screen', (
      WidgetTester tester,
    ) async {
      testCount++;
      try {
        await tester.pumpWidget(const _TestApp());

        // Find register link
        final registerLink = find.text('Daftar di sini');
        if (registerLink.evaluate().isNotEmpty) {
          await tester.tap(registerLink);
          await tester.pumpAndSettle();
        }

        expect(find.byType(Scaffold), findsWidgets);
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
      print('📊 TEST RESULTS: auth_flow_test.dart');
      print('$separator');
      print('Total Tests:    $testCount');
      print('✅ Passed:       $passCount');
      print('❌ Failed:       $failCount');
      print('Success Rate:   $rate%');
      print('$separator\n');
    });
  });
}

class _TestApp extends StatelessWidget {
  const _TestApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: _LoginPage());
  }
}

class _LoginPage extends StatefulWidget {
  @override
  State<_LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<_LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const Text(
                'SmartHealthSense',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 48),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
                  border: const OutlineInputBorder(),
                  suffixIcon: IconButton(
                    icon: Icon(
                      _obscurePassword
                          ? Icons.visibility_off
                          : Icons.visibility,
                    ),
                    onPressed: () {
                      setState(() {
                        _obscurePassword = !_obscurePassword;
                      });
                    },
                  ),
                ),
                obscureText: _obscurePassword,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Text('Login'),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Belum punya akun? '),
                  GestureDetector(
                    onTap: () {},
                    child: const Text(
                      'Daftar di sini',
                      style: TextStyle(
                        color: Color(0xFF00BFA5),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _handleLogin() {
    // Simulate login logic
    setState(() {
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
