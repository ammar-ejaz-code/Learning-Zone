import 'package:flutter/material.dart';
import 'package:learning_zone/statemanagement_course/state_easy.dart';
import 'package:learning_zone/statemanagement_course/state_medium.dart';
import 'package:learning_zone/statemanagement_course/state_hard.dart';
import 'package:learning_zone/statemanagement_course/state_quiz.dart';

class StateManagementCourse extends StatefulWidget {
  const StateManagementCourse({super.key});

  @override
  State<StateManagementCourse> createState() => _StateManagementCourseState();
}

class _StateManagementCourseState extends State<StateManagementCourse> {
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
              'STATE MANAGEMENT CONCEPTS',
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
          _stageCard(
            title: 'Stage 1',
            subtitle: 'Easy',
            image: 'assets/easy.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => StateEasy()),
            ),
          ),
          _stageCard(
            title: 'Stage 2',
            subtitle: 'Medium',
            image: 'assets/medium.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => StateMedium()),
            ),
          ),
          _stageCard(
            title: 'Stage 3',
            subtitle: 'Hard',
            image: 'assets/hard.png',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => StateHard()),
            ),
          ),

          /// ✅ FINAL QUIZ
          _finalQuizCard(),
        ],
      ),
    );
  }

  /// 🔁 GREEN STAGE CARD (Reusable)
  Widget _stageCard({
    required String title,
    required String subtitle,
    required String image,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                color: Colors.grey,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Image.asset(image),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                      color: Colors.white,
                    ),
                  ),
                  Text(subtitle, style: const TextStyle(color: Colors.white70)),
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

  /// 📝 FINAL QUIZ CARD (GREEN)
  Widget _finalQuizCard() {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => StateManagementFinalQuiz()),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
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
                color: Colors.grey,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              const SizedBox(width: 12),
              const CircleAvatar(
                radius: 30,
                backgroundColor: Colors.white,
                child: Icon(Icons.quiz, color: Color(0xFF006400), size: 30),
              ),
              const SizedBox(width: 12),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Final Quiz',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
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
              const Icon(Icons.arrow_forward_ios, color: Colors.white),
              const SizedBox(width: 12),
            ],
          ),
        ),
      ),
    );
  }
}