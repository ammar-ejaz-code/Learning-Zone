import 'package:flutter/material.dart';
import 'flutter_course.dart';

class FlutterEasy extends StatefulWidget {
  const FlutterEasy({super.key});

  @override
  State<FlutterEasy> createState() => _FlutterEasyState();
}

class _FlutterEasyState extends State<FlutterEasy> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> easyQuestions = [
    {
      'question': 'What is Flutter?',
      'answer':
      'Flutter is Google\'s UI toolkit that allows you to build Android, iOS, Web, and Desktop apps from a single codebase.',
      'tip': 'UI development is fast because of Hot Reload.'
    },
    {
      'question': 'What type of language is Dart?',
      'answer':
      'Dart is an object-oriented, class-based language with garbage collection and a syntax similar to Java/C-style languages.',
      'tip': 'Dart is the main language used with Flutter.'
    },
    {
      'question': 'What is a Widget?',
      'answer':
      'Everything in Flutter is a widget. Every UI element, including layout, text, rows, and columns, is written as a widget.',
      'tip': 'Stateless and Stateful widgets are the most common.'
    },
    {
      'question': 'What is Hot Reload used for?',
      'answer':
      'Hot Reload updates the app\'s UI without restarting it, greatly increasing development speed.',
      'tip': 'The app state is preserved during the reload.'
    },
    {
      'question': 'What is the use of Scaffold?',
      'answer':
      'Scaffold provides a basic page layout, including AppBar, Body, FloatingActionButton, Drawer, etc.',
      'tip': 'Wrapping every screen in a Scaffold gives a simple structure.'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(easyQuestions.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = easyQuestions.length;

    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF008000),
        title: Row(
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => FlutterCourse()),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER BASICS - STAGE 01',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(itemCount, (index) => _buildQuestionCard(index)),
            const SizedBox(height: 20),
            _buildSummaryCard(itemCount),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isExpandedList[index] = !isExpandedList[index];
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(color: Colors.grey, blurRadius: 4, offset: Offset(2, 2)),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      easyQuestions[index]['question']!,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: isExpandedList[index] ? 0.5 : 0,
                    child: const Icon(
                      Icons.arrow_drop_down_outlined,
                      size: 35,
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
              if (isExpandedList[index])
                Padding(
                  padding: const EdgeInsets.only(top: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Divider(color: Colors.white70),
                      Text(
                        easyQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(easyQuestions[index]['tip']!),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tipBox(String tip) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: Colors.amber),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              tip,
              style: TextStyle(
                color: Colors.green[800],
                fontStyle: FontStyle.italic,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard(int itemCount) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF006400), Color(0xFF03C03C)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(Icons.check_circle, color: Colors.white, size: 28),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Summary – $itemCount Easy Concepts\nYe concepts Flutter ka strong foundation banane ke liye essential hain.',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
