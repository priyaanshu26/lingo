import 'dart:math';
import 'package:flutter/material.dart';

class ScreenTwo extends StatefulWidget {
  const ScreenTwo({super.key});

  @override
  State<ScreenTwo> createState() => _ScreenTwoState();
}

class _ScreenTwoState extends State<ScreenTwo>
    with SingleTickerProviderStateMixin {
  late AnimationController _entryController;

  final List<String> languages = const [
    'हिंदी',
    'English',
    'मराठी',
    'தமிழ்',
    'اردو',
    'తెలుగు',
    'ಕನ್ನಡ',
    'മലയാളം',
    'Español',
  ];

  @override
  void initState() {
    super.initState();

    _entryController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..forward();
  }

  @override
  void dispose() {
    _entryController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final fadeAnim = CurvedAnimation(
      parent: _entryController,
      curve: Curves.easeOut,
    );

    final slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.04),
      end: Offset.zero,
    ).animate(fadeAnim);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF021B3A),
              Color(0xFF02132A),
            ],
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: fadeAnim,
            child: SlideTransition(
              position: slideAnim,
              child: Stack(
                children: [
                  //FLOATING LANGUAGES
                  ..._buildFloatingLanguages(),

                  //BIRD + SPEECH
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 110),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          _SpeechBubble(
                            text:
                            'So many languages!\nDon’t worry…\nWe’ll learn them together',
                          ),
                          const SizedBox(height: 12),
                          Image.asset(
                            'assets/images/birdie.png',
                            height: 110,
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// 🔘 CONTINUE BUTTON
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(24, 0, 24, 32),
                      child: SizedBox(
                        width: double.infinity,
                        height: 52,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00A6B2),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(26),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  //Floating language widgets
  List<Widget> _buildFloatingLanguages() {
    final random = Random();

    return List.generate(languages.length, (index) {
      final double top = 40 + random.nextDouble() * 260;
      final double left = random.nextDouble() * 400;

      return _FloatingText(
        text: languages[index],
        top: top,
        left: left,
        delay: index * 200,
      );
    });
  }
}

// Floating text animation widget
class _FloatingText extends StatefulWidget {
  final String text;
  final double top;
  final double left;
  final int delay;

  const _FloatingText({
    required this.text,
    required this.top,
    required this.left,
    required this.delay,
  });

  @override
  State<_FloatingText> createState() => _FloatingTextState();
}

class _FloatingTextState extends State<_FloatingText>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    );

    Future.delayed(Duration(milliseconds: widget.delay), () {
      if (mounted) _controller.repeat(reverse: true);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: widget.top,
      left: widget.left,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (_, child) {
          final offset =
              sin(_controller.value * 2 * pi) * 6; // gentle wave
          return Transform.translate(
            offset: Offset(0, offset),
            child: Opacity(
              opacity: 0.75,
              child: child,
            ),
          );
        },
        child: Text(
          widget.text,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}

//Speech bubble widget
class _SpeechBubble extends StatelessWidget {
  final String text;

  const _SpeechBubble({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      margin: const EdgeInsets.only(bottom: 4),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.92),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(
          color: Colors.black87,
          fontSize: 14,
          height: 1.3,
        ),
      ),
    );
  }
}
