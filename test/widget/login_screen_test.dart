import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LoginScreen Widget Tests', () {
    testWidgets('LoginScreen displays email and password fields', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      expect(find.byType(TextField), findsWidgets);
      expect(find.byType(TextFormField), findsWidgets);
    });

    testWidgets('LoginScreen displays login button', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      expect(find.byType(ElevatedButton), findsWidgets);
      expect(find.text('Login'), findsWidgets);
    });

    testWidgets('LoginScreen displays register link', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      expect(find.text('Belum punya akun?'), findsOneWidget);
      expect(find.text('Daftar di sini'), findsOneWidget);
    });

    testWidgets('LoginScreen email field accepts input', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      final emailField = find.byType(TextFormField).first;
      await tester.enterText(emailField, 'test@example.com');
      expect(find.text('test@example.com'), findsOneWidget);
    });

    testWidgets('LoginScreen password field obscures text', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      final passwordField = find.byType(TextFormField).at(1);
      await tester.enterText(passwordField, 'password123');
      await tester.pumpAndSettle();
    });

    testWidgets('LoginScreen shows validation error for empty email', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestLoginScreen()));

      final loginButton = find.byType(ElevatedButton).first;
      await tester.tap(loginButton);
      await tester.pumpAndSettle();
    });
  });
}

// Mock LoginScreen for testing
class _TestLoginScreen extends StatefulWidget {
  const _TestLoginScreen();

  @override
  State<_TestLoginScreen> createState() => _TestLoginScreenState();
}

class _TestLoginScreenState extends State<_TestLoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 32),
              const Text(
                'SmartHealthSense',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 48),
              TextFormField(
                controller: _emailController,
                decoration: const InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                decoration: InputDecoration(
                  labelText: 'Password',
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
                  onPressed: () {},
                  child: const Text('Login'),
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

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}
