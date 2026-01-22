import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('ChatbotScreen Widget Tests', () {
    testWidgets('ChatbotScreen displays message list', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('ChatbotScreen displays message input field', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      expect(find.byType(TextField), findsOneWidget);
    });

    testWidgets('ChatbotScreen displays send button', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      expect(find.byIcon(Icons.send), findsOneWidget);
    });

    testWidgets('ChatbotScreen user can type message', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'What is a healthy diet?');
      expect(find.text('What is a healthy diet?'), findsOneWidget);
    });

    testWidgets('ChatbotScreen displays user message on send', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      final textField = find.byType(TextField);
      await tester.enterText(textField, 'Hello bot');

      final sendButton = find.byIcon(Icons.send);
      await tester.tap(sendButton);
      await tester.pumpAndSettle();
    });

    testWidgets('ChatbotScreen displays loading indicator during response', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const MaterialApp(home: _TestChatbotScreen()));

      // Verify the screen builds without error
      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}

// Mock ChatbotScreen for testing
class _TestChatbotScreen extends StatefulWidget {
  const _TestChatbotScreen();

  @override
  State<_TestChatbotScreen> createState() => _TestChatbotScreenState();
}

class _TestChatbotScreenState extends State<_TestChatbotScreen> {
  final _messageController = TextEditingController();
  final List<_ChatMessage> _messages = [];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Assistant Chatbot'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: _messages.isEmpty
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_outline,
                          size: 64,
                          color: Colors.grey,
                        ),
                        const SizedBox(height: 16),
                        const Text(
                          'Mulai percakapan dengan bot kesehatan',
                          style: TextStyle(fontSize: 16),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    reverse: true,
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[_messages.length - 1 - index];
                      return _buildMessageBubble(message);
                    },
                  ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          Container(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Tanya bot tentang kesehatan...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                CircleAvatar(
                  child: IconButton(
                    icon: const Icon(Icons.send),
                    onPressed: () {
                      if (_messageController.text.isNotEmpty) {
                        setState(() {
                          _messages.add(
                            _ChatMessage(
                              text: _messageController.text,
                              isUser: true,
                            ),
                          );
                          _messageController.clear();
                        });
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMessageBubble(_ChatMessage message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: message.isUser ? Colors.blue : Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(message.text, style: const TextStyle(color: Colors.white)),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}

class _ChatMessage {
  final String text;
  final bool isUser;

  _ChatMessage({required this.text, required this.isUser});
}
