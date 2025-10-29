import 'dart:math';
import 'package:flutter/material.dart';
import 'daily_journal_page.dart';

class FancyHomePage extends StatefulWidget {
  const FancyHomePage({super.key});

  @override
  State<FancyHomePage> createState() => _FancyHomePageState();
}

class _FancyHomePageState extends State<FancyHomePage>
    with TickerProviderStateMixin {
  int selectedIndex = -1;
  double stressLevel = 0.4;
  late AnimationController _floatController;
  late AnimationController _mistController;

  // Daftar Mood
  final List<Map<String, dynamic>> moods = [
    {'name': 'Happy', 'icon': Icons.sentiment_very_satisfied, 'color': Colors.orange},
    {'name': 'Calm', 'icon': Icons.self_improvement, 'color': Colors.teal},
    {'name': 'Focused', 'icon': Icons.psychology, 'color': Colors.indigo},
    {'name': 'Sad', 'icon': Icons.sentiment_dissatisfied, 'color': Colors.blueGrey},
    {'name': 'Tired', 'icon': Icons.bedtime, 'color': Colors.amber},
    {'name': 'Anxious', 'icon': Icons.sentiment_neutral, 'color': Colors.pinkAccent},
    {'name': 'Excited', 'icon': Icons.flash_on, 'color': Colors.deepOrangeAccent},
    {'name': 'Lonely', 'icon': Icons.sentiment_very_dissatisfied, 'color': Colors.purpleAccent},
    {'name': 'Grateful', 'icon': Icons.favorite, 'color': Colors.redAccent},
    {'name': 'Motivated', 'icon': Icons.trending_up, 'color': Colors.green},
    {'name': 'Relaxed', 'icon': Icons.beach_access, 'color': Colors.lightBlueAccent},
    {'name': 'Bored', 'icon': Icons.hourglass_empty, 'color': Colors.grey},
  ];

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);

    _mistController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    _mistController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    int column = width < 600 ? 2 : width < 900 ? 3 : 4;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text("Mood Tracker & Stress Level"),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Stack(
        children: [
          // 🌫 Background kabut animasi
          AnimatedBuilder(
            animation: _mistController,
            builder: (context, _) {
              final move = sin(_mistController.value * 2 * pi) * 50;
              return Stack(
                children: [
                  Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFFE0F7FA),
                          Color(0xFFFCE4EC),
                          Color(0xFFE3F2FD),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                  ),
                  AnimatedPositioned(
                    duration: const Duration(seconds: 3),
                    top: 120 + move,
                    left: 50 + move,
                    child: _buildMistBlob(200, Colors.tealAccent.shade100),
                  ),
                  AnimatedPositioned(
                    duration: const Duration(seconds: 3),
                    bottom: 100 - move,
                    right: 40 - move,
                    child: _buildMistBlob(250, Colors.pink.shade100),
                  ),
                ],
              );
            },
          ),

          // Grid Mood
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 12, right: 12, bottom: 90),
            child: LayoutBuilder(
              builder: (context, constraints) {
                int column;
                if (constraints.maxWidth < 600) {
                  column = 2;
                } else if (constraints.maxWidth < 900) {
                  column = 3;
                } else {
                  column = 4;
                }

                return GridView.builder(
                  itemCount: moods.length,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: column,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, i) {
                    final mood = moods[i];
                    final isActive = selectedIndex == i;

                    return TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: Duration(milliseconds: 600 + i * 100),
                      builder: (context, value, child) => Opacity(
                        opacity: value,
                        child: Transform.translate(
                          offset: Offset(0, (1 - value) * 60),
                          child: child,
                        ),
                      ),
                      child: GestureDetector(
                        onTap: () => setState(() => selectedIndex = isActive ? -1 : i),
                        child: AnimatedBuilder(
                          animation: _floatController,
                          builder: (context, _) {
                            final lift = sin(_floatController.value * pi * 2) * 6;
                            return Transform.translate(
                              offset: Offset(0, isActive ? lift : 0),
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 500),
                                curve: Curves.easeOutBack,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: isActive
                                        ? [mood['color'], mood['color'].withAlpha(180)]
                                        : [mood['color'].withAlpha(70), Colors.white],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                  borderRadius: BorderRadius.circular(isActive ? 28 : 16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: mood['color'].withAlpha(isActive ? 150 : 60),
                                      blurRadius: isActive ? 25 : 10,
                                      spreadRadius: isActive ? 4 : 1,
                                      offset: const Offset(0, 6),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(
                                        mood['icon'],
                                        size: isActive ? 70 : 50,
                                        color: isActive ? Colors.white : mood['color'],
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        mood['name'],
                                        style: TextStyle(
                                          fontSize: isActive ? 20 : 16,
                                          fontWeight: FontWeight.bold,
                                          color: isActive ? Colors.white : Colors.black87,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),

          // 🔘 Tombol menuju Daily Journal (Modul 3 API)
          Positioned(
            bottom: 20,
            left: 20,
            right: 20,
            child: GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    transitionDuration: const Duration(milliseconds: 700),
                    pageBuilder: (_, __, ___) => const DailyJournalPage(),
                    transitionsBuilder: (context, animation, _, child) =>
                        FadeTransition(opacity: animation, child: ScaleTransition(scale: animation, child: child)),
                  ),
                );
              },
              child: Hero(
                tag: "dailyJournal",
                child: Container(
                  height: 70,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF80DEEA), Color(0xFF4DD0E1)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: const [
                      BoxShadow(color: Colors.black26, blurRadius: 10, offset: Offset(0, 4)),
                    ],
                  ),
                  child: const Center(
                    child: Text(
                      "Open Daily Journal (API)",
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ☁️ Kabut animasi
  Widget _buildMistBlob(double size, Color color) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color.withAlpha(100), Colors.transparent],
        ),
      ),
    );
  }
}
