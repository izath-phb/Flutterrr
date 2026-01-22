import 'package:flutter/material.dart';

class FloatingChatbot extends StatefulWidget {
  final VoidCallback onTap;

  const FloatingChatbot({super.key, required this.onTap});

  @override
  State<FloatingChatbot> createState() => _FloatingChatbotState();
}

class _FloatingChatbotState extends State<FloatingChatbot> {
  late double x;
  late double y;
  bool _initialized = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // ================= INIT POSISI AMAN =================
    if (!_initialized) {
      x = size.width - 80;
      y = size.height * 0.65;
      _initialized = true;
    }

    return Positioned(
      left: x,
      top: y,
      child: Draggable(
        feedback: _chatbotButton(),
        childWhenDragging: const SizedBox.shrink(),
        onDragEnd: (details) {
          setState(() {
            x = details.offset.dx.clamp(0, size.width - 64);
            y = details.offset.dy.clamp(80, size.height - 120);
          });
        },
        child: GestureDetector(onTap: widget.onTap, child: _chatbotButton()),
      ),
    );
  }

  Widget _chatbotButton() {
    return Material(
      color: Colors.transparent,
      child: Container(
        width: 64,
        height: 64,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Color(0xFF00BFA5), Color(0xFF1DE9B6)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.35),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: const Icon(Icons.smart_toy, color: Colors.white, size: 32),
      ),
    );
  }
}
