import 'package:flutter/material.dart';

class StateMedium extends StatefulWidget {
  const StateMedium({super.key});

  @override
  State<StateMedium> createState() => _StateMediumState();
}

class _StateMediumState extends State<StateMedium> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> mediumQuestions = [
    {'question': 'What is Provider?', 'answer': 'Provider is a package for state management that uses InheritedWidget internally.', 'tip': 'Use Provider for simple global state.'},
    {'question': 'What is ChangeNotifier?', 'answer': 'A class that provides change notifications to its listeners.', 'tip': 'Usually used with Provider.'},
    {'question': 'What is Consumer?', 'answer': 'Widget that listens to a ChangeNotifier and rebuilds when notified.', 'tip': 'Use Consumer to access state in widget tree.'},
    {'question': 'What is MultiProvider?', 'answer': 'Allows providing multiple providers at once.', 'tip': 'Avoid nesting multiple providers.'},
    {'question': 'What is ValueNotifier?', 'answer': 'A simple way to hold a single value and notify listeners.', 'tip': 'Good for small pieces of state.'},
    {'question': 'What is Riverpod?', 'answer': 'A modern state management solution that is compile-time safe and testable.', 'tip': 'Riverpod can replace Provider in larger apps.'},
    {'question': 'What is Bloc?', 'answer': 'Bloc is a state management pattern using streams and events.', 'tip': 'Bloc separates business logic from UI.'},
    {'question': 'What is setState() limitation?', 'answer': 'Cannot manage state across multiple widgets efficiently.', 'tip': 'Use Provider, Bloc, or Riverpod for global state.'},
    {'question': 'What is Context.read()?', 'answer': 'Used to read a provider value without listening for changes.', 'tip': 'Use it outside the build method for actions.'},
    {'question': 'What is Context.watch()?', 'answer': 'Listens to provider changes and rebuilds the widget.', 'tip': 'Use it inside build method when UI depends on state.'},
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(mediumQuestions.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = mediumQuestions.length;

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
              'STATE MANAGEMENT - STAGE 02',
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
                      mediumQuestions[index]['question']!,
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
                        mediumQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(mediumQuestions[index]['tip']!),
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
                'Summary - $itemCount State Management Concepts\nThese concepts are essential for building a strong foundation in Flutter State Management.',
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