import 'package:flutter/material.dart';
import 'flutter_easy.dart';
import 'flutter_medium.dart';
import 'flutter_hard.dart';
import 'flutter_quiz.dart';

class FlutterCourse extends StatefulWidget {
  const FlutterCourse({super.key});

  @override
  State<FlutterCourse> createState() => _FlutterCourseState();
}

class _FlutterCourseState extends State<FlutterCourse> {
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
              'FLUTTER CONCEPTS',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildStageCard(
                'Stage 1', 'Easy', 'assets/easy.png', FlutterEasy()),
            _buildStageCard(
                'Stage 2', 'Medium', 'assets/medium.png', FlutterMedium()),
            _buildStageCard(
                'Stage 3', 'Hard', 'assets/hard.png', FlutterHard()),
            _buildQuizCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildStageCard(String stage, String level, String assetPath,
      Widget navigateTo) {
    return InkWell(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => navigateTo));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey, blurRadius: 4, offset: Offset(2, 2)),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Image.asset(assetPath),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(stage, style: const TextStyle(color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold)),
                  Text(level, style: const TextStyle(color: Colors.white70)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.expand_more, color: Colors.white),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuizCard() {
    return InkWell(
      onTap: () {
        Navigator.push(
            context, MaterialPageRoute(builder: (_) => FlutterFinalQuiz()));
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10),
        child: Container(
          height: 100,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                  color: Colors.grey, blurRadius: 4, offset: Offset(2, 2)),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: const Icon(
                    Icons.quiz, color: Color(0xFF006400), size: 30),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text('Final Quiz', style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white)),
                  Text('Test Your Knowledge',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
              const Spacer(),
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }
}
