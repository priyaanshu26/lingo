import 'package:flutter/material.dart';
import 'package:lingo/screens/screen_two.dart';

class ScreenOne extends StatefulWidget {
  const ScreenOne({super.key});

  @override
  State<ScreenOne> createState() => _ScreenOneState();
}

class _ScreenOneState extends State<ScreenOne> {
  int currentIndex = 0;

  final List<_ScreenContent> contents = const [
    _ScreenContent(
      title: 'HEY YOU!!',
      subtitle: 'Ready to explore?',
      description:
      'Words ahead!\nSome are easy.\nSome will trip you.\nThat’s the fun part!',
      characterName: 'HUMPA',
      imagePath: 'assets/images/humpa.png',
    ),
    _ScreenContent(
      title: 'LET’S LEARN!',
      subtitle: 'One word at a time!',
      description:
      'No rush.\nNo fear.\nJust curiosity and cool new words.',
      characterName: 'LORA',
      imagePath: 'assets/images/lora.png',
    ),
    _ScreenContent(
      title: 'WAIT...',
      subtitle: 'What does that mean?',
      description:
      'I heard the word.\nI liked the word.\nI forgot the word.\nLet’s learn it again.',
      characterName: 'PIP',
      imagePath: 'assets/images/birdie.png',
    ),
  ];

  void _next() {
    if (currentIndex < contents.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => const ScreenTwo(),
        ),
      );
    }
  }


  @override
  Widget build(BuildContext context) {
    final content = contents[currentIndex];

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF021B3A),
              Color(0xF90E4A80),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),

                  //Text
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    switchInCurve: Curves.easeOut,
                    switchOutCurve: Curves.easeIn,
                    transitionBuilder: (child, animation) {
                      final slide = Tween<Offset>(
                        begin: const Offset(0, 0.8),
                        end: Offset.zero,
                      ).animate(animation);

                      return FadeTransition(
                        opacity: animation,
                        child: SlideTransition(
                          position: slide,
                          child: child,
                        ),
                      );
                    },
                    child: SizedBox(
                      key: ValueKey(content.title),
                      width: double.infinity,
                      child: Column(
                        children: [
                          Text(
                            content.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 42,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: 2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            content.subtitle,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Padding(
                            padding:
                            const EdgeInsets.symmetric(horizontal: 32),
                            child: Text(
                              content.description,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontSize: 16,
                                color: Colors.white70,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  //Character
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 550),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      final isIncoming =
                          child.key == ValueKey(content.imagePath);

                      final offsetAnimation = Tween<Offset>(
                        begin: isIncoming ? const Offset(1.0, -1.0) : Offset.zero,
                        end: isIncoming ? Offset.zero : const Offset(-1.0, 1.0),
                      ).animate(animation);

                      return SlideTransition(
                        position: offsetAnimation,
                        child: FadeTransition(
                          opacity: animation,
                          child: child,
                        ),
                      );
                    },
                    child: SizedBox(
                      key: ValueKey(content.imagePath),
                      width: double.infinity,
                      child: Image.asset(
                        content.imagePath,
                        height: 220,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 400),
                    child: Text(
                      content.characterName,
                      key: ValueKey(content.characterName),
                      style: const TextStyle(
                        color: Colors.white,
                        letterSpacing: 3,
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const Spacer(),

                  // Next Button
                  GestureDetector(
                    onTap: _next,
                    child: Container(
                      height: 64,
                      width: 64,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF6FCF97),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.25),
                            blurRadius: 12,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.arrow_forward, // ✅ NOT Image.asset
                        color: Colors.black,
                        size: 28,
                      ),
                    ),
                  ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ScreenContent {
  final String title;
  final String subtitle;
  final String description;
  final String characterName;
  final String imagePath;

  const _ScreenContent({
    required this.title,
    required this.subtitle,
    required this.description,
    required this.characterName,
    required this.imagePath,
  });
}
