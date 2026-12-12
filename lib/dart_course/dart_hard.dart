import 'package:flutter/material.dart';

class DartHard extends StatefulWidget {
  const DartHard({super.key});

  @override
  State<DartHard> createState() => _DartHardState();
}

class _DartHardState extends State<DartHard> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> hardQuestions = [
    {
      'question': 'What are Isolates in Dart?',
      'answer': 'Isolates are independent memory heaps running in parallel. Unlike threads, they don’t share memory. Communication happens through message passing. Flutter uses one main isolate, but you can spawn new isolates for heavy CPU work.',
      'tip': 'Use compute() in Flutter to run heavy tasks on another isolate'
    },
    {
      'question': 'Explain Sound Null Safety at compiler level.',
      'answer': 'With sound null safety, Dart guarantees at compile-time that a non-nullable variable can never be null. Compiler performs static analysis and eliminates many null checks, making code faster and safer.',
      'tip': 'Avoid "!" operator unless you’re 100% sure'
    },
    {
      'question': 'What are Generics with Constraints?',
      'answer': 'Generics can be restricted using "extends". Example: class Repo<T extends Model>. This forces T to follow a specific structure, enabling type-safe reusable components.',
      'tip': 'Use generics with constraints in large architectures'
    },
    {
      'question': 'Define Singleton Pattern using Dart Factory.',
      'answer': 'A singleton is created by making the constructor private and returning the same instance using a factory constructor. This ensures only one instance exists in the whole app.',
      'tip': 'Use for caching, config managers, database services'
    },
    {
      'question': 'What are Futures with Zones?',
      'answer': 'Zones allow you to intercept asynchronous operations globally. You can override errors, timers, and microtasks. Useful for debugging, performance, and error tracking.',
      'tip': 'Flutter uses Zones internally to track async errors'
    },
    {
      'question': 'Explain Metaprogramming with Mirrors (Not supported in Flutter).',
      'answer': 'Dart mirrors provide reflection: inspecting types, invoking methods dynamically. But mirrors break tree-shaking, so Flutter does NOT support them.',
      'tip': 'For Flutter, use code generation instead of reflection'
    },
    {
      'question': 'What are Custom Operators in Dart?',
      'answer': 'You can overload operators like +, -, [], == by defining methods: operator +(MyClass other). This improves expressiveness but must be used responsibly.',
      'tip': 'Operator overloading is powerful but can reduce clarity'
    },
    {
      'question': 'What is Callable Class in Dart?',
      'answer': 'Any class with a call() method becomes callable like a function. Example: obj(5). Useful for building function-style utilities or dependency providers.',
      'tip': 'Use for clean, functional-style architecture'
    },
    {
      'question': 'Explain Stream Transformers.',
      'answer': 'Transformers modify a stream’s data before delivering it to listeners. Example: converting raw data to models. They allow chaining and customizing stream behaviors.',
      'tip': 'Great for cleaning noisy data or parsing events'
    },
    {
      'question': 'What is FFI and how Dart interacts with native code?',
      'answer': 'FFI (Foreign Function Interface) lets Dart call C/C++ native libraries at high speed. This bypasses platform channels for performance-critical tasks.',
      'tip': 'Use FFI only when performance matters seriously'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(hardQuestions.length, (index) => false);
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
                Navigator.pop(context);
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'DART HARD - STAGE 03',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 20),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(hardQuestions.length, (index) => _buildQuestionCard(index)),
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
                      hardQuestions[index]['question']!,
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
                        hardQuestions[index]['answer']!,
                        style: const TextStyle(color: Colors.white, fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(hardQuestions[index]['tip']!)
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
                'Summary - ${hardQuestions.length} Hard Concepts\nThese advanced concepts are essential for mastering Dart at a deep level.',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
