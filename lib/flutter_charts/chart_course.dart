import 'package:flutter/material.dart';
import 'package:learning_zone/flutter_charts/chart_easy.dart';
import 'package:learning_zone/flutter_charts/chart_hard.dart';
import 'package:learning_zone/flutter_charts/chart_medium.dart';
import 'package:learning_zone/flutter_charts/flutter_charts_quiz.dart';

class FlutterChartCourse extends StatefulWidget {
  const FlutterChartCourse({super.key});

  @override
  State<FlutterChartCourse> createState() => _FlutterChartCourseState();
}

class _FlutterChartCourseState extends State<FlutterChartCourse> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF008000),
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
      onPressed: () {
     Navigator.pop(context);
     },

            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER CHART CONCEPTS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          _greenStageCard(
            title: 'Stage 1',
            subtitle: 'Easy',
            image: 'assets/easy.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChartEasy()),
            ),
          ),
          _greenStageCard(
            title: 'Stage 2',
            subtitle: 'Medium',
            image: 'assets/medium.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChartMedium()),
            ),
          ),
          _greenStageCard(
            title: 'Stage 3',
            subtitle: 'Hard',
            image: 'assets/hard.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => ChartHard()),
            ),
          ),
          _greenFinalQuizCard(),
        ],
      ),
    );
  }

  // ================= GREEN STAGE CARD =================
  Widget _greenStageCard({
    required String title,
    required String subtitle,
    required String image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 4)],
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Image.asset(image, height: 35),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(color: Colors.white70)),
                ],
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(right: 16),
                child: Icon(Icons.arrow_forward_ios, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ================= GREEN FINAL QUIZ CARD =================
  Widget _greenFinalQuizCard() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => FlutterChartFinalQuiz()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 4)],
          ),
          child: Row(
            children: [
              const SizedBox(width: 16),
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(Icons.quiz, color: Colors.green, size: 30),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Final Quiz',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  Text(
                    'Test Your Knowledge',
                    style: TextStyle(color: Colors.white70),
                  ),
                ],
              ),
              const Spacer(),
              const Padding(
                padding: EdgeInsets.only(right: 16),
                child: Icon(Icons.arrow_forward_ios, color: Colors.white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
