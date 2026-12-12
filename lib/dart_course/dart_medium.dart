import 'package:flutter/material.dart';
import 'dart_course.dart';

class DartMedium extends StatefulWidget {
  const DartMedium({super.key});

  @override
  State<DartMedium> createState() => _DartMediumState();
}

class _DartMediumState extends State<DartMedium> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> mediumQuestions = [
    {
      'question': 'What are Named Parameters in Dart?',
      'answer': 'Named parameters improve readability. Dart allows required, optional, and default-valued named parameters. Example: myFunc({required int age, String name = "Guest"})',
      'tip': 'Always mark necessary parameters as "required"'
    },
    {
      'question': 'What are Higher-Order Functions?',
      'answer': 'A higher-order function is a function that takes another function as a parameter, returns a function, or both. These allow functional-style programming.',
      'tip': 'map(), where(), reduce() are common higher-order functions'
    },
    {
      'question': 'What is a Lambda (Anonymous Function)?',
      'answer': 'A lambda is a function without a name. Syntax: (x) => x * 2; Useful for short inline operations.',
      'tip': 'Use lambdas to make code clean and short'
    },
    {
      'question': 'Explain Factory Constructors.',
      'answer': 'A factory constructor does not always create a new instance. Useful for returning cached instances or custom logic before object creation.',
      'tip': 'Use factory when controlling instance creation'
    },
    {
      'question': 'What is Late Keyword?',
      'answer': 'late tells Dart: "I will assign this variable before using it". Helpful for lazy initialization and dependency injection.',
      'tip': 'Use late with caution — uninitialized late variable throws error'
    },
    {
      'question': 'What is an Extension Method?',
      'answer': 'Extensions add new methods to existing classes without modifying the source code. Syntax: extension MyExtension on String { method here }',
      'tip': 'Great for adding reusable helpers on built-in classes'
    },
    {
      'question': 'Difference Between final and const?',
      'answer': 'final = value assigned once at runtime. const = compile-time constant. const objects are canonicalized (shared).',
      'tip': 'Use const whenever possible to improve performance'
    },
    {
      'question': 'What is Mixins in Dart?',
      'answer': 'Mixins allow you to reuse methods across multiple classes without inheritance. Use with "with" keyword.',
      'tip': 'Use mixins to avoid unnecessary inheritance chains'
    },
    {
      'question': 'What is an Abstract Class?',
      'answer': 'Abstract classes cannot be instantiated. They define structure and behavior for subclasses using abstract methods.',
      'tip': 'Use abstract class for shared behavior patterns'
    },
    {
      'question': 'What is async*, yield, and Streams?',
      'answer': 'async* creates a stream using yield/yield*. Great for creating event emitters. yield pushes values one by one.',
      'tip': 'Use async* when producing multiple async results over time'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(mediumQuestions.length, (index) => false);
  }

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
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => DartCourse()),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'DART MEDIUM - STAGE 02',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(mediumQuestions.length, (index) => _buildQuestionCard(index)),
            const SizedBox(height: 20),
            _buildSummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: GestureDetector(
        onTap: () => setState(() => isExpandedList[index] = !isExpandedList[index]),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF006400), Color(0xFF03C03C)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [BoxShadow(color: Colors.grey, blurRadius: 4, offset: Offset(2, 2))],
          ),
          padding: const EdgeInsets.all(12),
          child: Column(
            children: [
              Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: Colors.white,
                    child: Text(
                      '${index + 1}',
                      style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      mediumQuestions[index]['question']!,
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: isExpandedList[index] ? 0.5 : 0,
                    child: const Icon(Icons.arrow_drop_down_outlined, size: 35, color: Colors.white),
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
                        mediumQuestions[index]['answer']!,
                        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(mediumQuestions[index]['tip']!)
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
              style: TextStyle(color: Colors.green[800], fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSummaryCard() {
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
                'Summary - ${mediumQuestions.length} Medium Concepts\nThese medium-level concepts are critical for writing clean, efficient, and scalable Dart code.',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
