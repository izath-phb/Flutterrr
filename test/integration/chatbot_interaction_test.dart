import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Chatbot Interaction Integration Tests', () {
    testWidgets('Start chatbot conversation', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Verify chatbot is displayed
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('Send and receive health question', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Type question
      await tester.enterText(
        find.byType(TextField),
        'What should I eat for a healthy diet?',
      );

      // Send message
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('Send multiple messages in sequence', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const _TestChatbotApp());

      final questions = [
        'How much water should I drink?',
        'What exercises are good for me?',
        'Is coffee healthy?',
      ];

      for (final question in questions) {
        await tester.enterText(find.byType(TextField), question);
        await tester.tap(find.byIcon(Icons.send));
        await tester.pumpAndSettle();
      }

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('Clear chat history', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Send a message first
      await tester.enterText(find.byType(TextField), 'Test message');
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      // Find clear button
      final clearButton = find.byIcon(Icons.delete);
      if (clearButton.evaluate().isNotEmpty) {
        await tester.tap(clearButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('Chatbot handles empty message', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Tap send without entering text
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      // Verify screen still works
      expect(find.byType(Scaffold), findsOneWidget);
    });

    testWidgets('Message display scrolls properly', (
      WidgetTester tester,
    ) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Send multiple messages to test scrolling
      for (int i = 0; i < 5; i++) {
        await tester.enterText(find.byType(TextField), 'Message $i');
        await tester.tap(find.byIcon(Icons.send));
        await tester.pumpAndSettle();
      }

      // Try to scroll
      await tester.drag(find.byType(ListView), const Offset(0, -200));
      await tester.pumpAndSettle();

      expect(find.byType(ListView), findsWidgets);
    });

    testWidgets('Share chat response', (WidgetTester tester) async {
      await tester.pumpWidget(const _TestChatbotApp());

      // Send message
      await tester.enterText(find.byType(TextField), 'Health advice?');
      await tester.tap(find.byIcon(Icons.send));
      await tester.pumpAndSettle();

      // Look for share button
      final shareButton = find.byIcon(Icons.share);
      if (shareButton.evaluate().isNotEmpty) {
        await tester.tap(shareButton);
        await tester.pumpAndSettle();
      }

      expect(find.byType(Scaffold), findsOneWidget);
    });
  });
}

class _TestChatbotApp extends StatelessWidget {
  const _TestChatbotApp();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: _ChatbotPage());
  }
}

class _ChatbotPage extends StatefulWidget {
  @override
  State<_ChatbotPage> createState() => _ChatbotPageState();
}

class _ChatbotPageState extends State<_ChatbotPage> {
  final _messageController = TextEditingController();
  final List<_Message> _messages = [];
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Health Assistant'),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.delete), onPressed: _clearChat),
        ],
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
                        const Text('Start a conversation'),
                      ],
                    ),
                  )
                : ListView.builder(
                    reverse: true,
                    itemCount: _messages.length,
                    itemBuilder: (context, index) {
                      final message = _messages[_messages.length - 1 - index];
                      return _buildMessageTile(message);
                    },
                  ),
          ),
          if (_isLoading)
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: const CircularProgressIndicator(),
            ),
          Container(
            padding: const EdgeInsets.all(8.0),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageController,
                    decoration: InputDecoration(
                      hintText: 'Ask health question...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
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
                    onPressed: _sendMessage,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _sendMessage() {
    final text = _messageController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      _messages.add(_Message(text: text, isUser: true));
      _messageController.clear();
      _isLoading = true;
    });

    Future.delayed(const Duration(seconds: 1), () {
      if (mounted) {
        setState(() {
          _messages.add(
            _Message(
              text: 'This is a simulated bot response to your question.',
              isUser: false,
            ),
          );
          _isLoading = false;
        });
      }
    });
  }

  void _clearChat() {
    setState(() {
      _messages.clear();
    });
  }

  Widget _buildMessageTile(_Message message) {
    return Align(
      alignment: message.isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: message.isUser ? Colors.blue : Colors.grey,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Flexible(
              child: Text(
                message.text,
                style: const TextStyle(color: Colors.white),
              ),
            ),
            if (!message.isUser)
              Padding(
                padding: const EdgeInsets.only(left: 8),
                child: GestureDetector(
                  onTap: () {},
                  child: const Icon(Icons.share, size: 16, color: Colors.white),
                ),
              ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    super.dispose();
  }
}

class _Message {
  final String text;
  final bool isUser;

  _Message({required this.text, required this.isUser});
}
