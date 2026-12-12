import 'package:flutter/material.dart';
import 'dart_course.dart';

class DartEasy extends StatefulWidget {
  const DartEasy({super.key});

  @override
  State<DartEasy> createState() => _DartEasyState();
}

class _DartEasyState extends State<DartEasy> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> dartQuestions = [
    {
      'question': 'What is Dart?',
      'answer':
      'Dart is a client-optimized, object-oriented programming language developed by Google. It is used for building web, server, desktop, and mobile applications.',
      'tip': 'Dart is easy to learn if you know Java or JavaScript'
    },
    {
      'question': 'Who developed Dart?',
      'answer': 'Dart was developed by Google and first appeared in 2011.',
      'tip': 'Google also developed Flutter which uses Dart as its primary language'
    },
    {
      'question': 'What is Flutter?',
      'answer':
      'Flutter is Google\'s UI toolkit for building natively compiled applications for mobile, web, and desktop from a single codebase. It uses Dart as its programming language.',
      'tip': 'Flutter apps are written in Dart'
    },
    {
      'question': 'Is Dart compiled or interpreted?',
      'answer':
      'Dart can be both compiled (AOT - Ahead of Time) and interpreted (JIT - Just in Time). For mobile apps, it\'s usually compiled to native code.',
      'tip': 'JIT compilation enables hot reload in Flutter development'
    },
    {
      'question': 'What are Dart\'s main features?',
      'answer':
      'Key features include: Strong typing (with type inference), Object-oriented, Garbage collected, Supports both JIT and AOT compilation, Async-await for asynchronous programming.',
      'tip': 'Dart has excellent support for asynchronous programming'
    },
    {
      'question': 'What is the "main()" function?',
      'answer':
      'The main() function is the entry point of every Dart application. Execution starts from this function.',
      'tip': 'Every Dart program must have a main() function'
    },
    {
      'question': 'How to declare variables in Dart?',
      'answer':
      'Variables can be declared using: var (type inference), final (single assignment), const (compile-time constant), or explicit types like int, String, double, bool.',
      'tip': 'Use "final" for variables that won\'t change after initialization'
    },
    {
      'question': 'What are Dart data types?',
      'answer':
      'Basic types: int, double, num, String, bool, List, Map, Set, Runes, Symbol. Everything is an object in Dart.',
      'tip': 'All types in Dart are objects, including primitives'
    },
    {
      'question': 'What is null safety in Dart?',
      'answer':
      'Null safety is a feature that helps prevent null reference errors. Variables are non-nullable by default, and you must explicitly declare if they can be null using "?".',
      'tip': 'Use "?" to declare nullable variables: String? name;'
    },
    {
      'question': 'What is the difference between "==" and "==="?',
      'answer':
      'Dart only has "==" for equality comparison (compares values). There is no "===" operator. For identity comparison, use the "identical()" function.',
      'tip': 'Use "identical(a, b)" to check if two references are to the same object'
    },
    {
      'question': 'What are Dart packages?',
      'answer':
      'Packages are reusable libraries that can be shared. They are managed using pub.dev (Dart\'s package repository) and pubspec.yaml file.',
      'tip': 'Check pub.dev for thousands of useful Dart packages'
    },
    {
      'question': 'How to handle exceptions in Dart?',
      'answer':
      'Use try-catch blocks: try { // code } catch (e) { // handle error } finally { // cleanup }. You can also use on to catch specific exceptions.',
      'tip': 'Always handle exceptions to prevent app crashes'
    },
    {
      'question': 'What is async/await in Dart?',
      'answer':
      'Async/await is used for asynchronous programming. Mark a function as "async" and use "await" to wait for asynchronous operations to complete without blocking.',
      'tip': 'Async functions always return a Future'
    },
    {
      'question': 'What is a Future in Dart?',
      'answer':
      'A Future represents a potential value or error that will be available at some time in the future. It\'s used for asynchronous operations.',
      'tip': 'Use .then() or async/await to work with Futures'
    },
    {
      'question': 'What is a Stream in Dart?',
      'answer':
      'A Stream is a sequence of asynchronous events. It\'s like a Future but provides multiple values over time. Used for continuous data like user input or WebSockets.',
      'tip': 'Use StreamBuilder in Flutter to rebuild UI based on stream data'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(dartQuestions.length, (index) => false);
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
              'DART BASICS - STAGE 01',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(dartQuestions.length, (index) => _buildQuestionCard(index)),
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
                      dartQuestions[index]['question']!,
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
                      Divider(color: Colors.white70),
                      Text(
                        dartQuestions[index]['answer']!,
                        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 10),
                      Container(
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
                                dartQuestions[index]['tip']!,
                                style: TextStyle(color: Colors.green[800], fontStyle: FontStyle.italic),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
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
                'Summary - ${dartQuestions.length} Basic Concepts\nYou\'ve learned the fundamental concepts of Dart programming language.',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
