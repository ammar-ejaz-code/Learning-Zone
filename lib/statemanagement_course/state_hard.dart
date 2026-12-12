import 'package:flutter/material.dart';

class StateHard extends StatefulWidget {
  const StateHard({super.key});

  @override
  State<StateHard> createState() => _StateHardState();
}

class _StateHardState extends State<StateHard> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> hardQuestions = [
    {'question': 'What is Bloc pattern?', 'answer': 'Bloc uses streams to separate business logic from UI.', 'tip': 'BlocListener rebuilds widgets on state change.'},
    {'question': 'What are Events in Bloc?', 'answer': 'Events are inputs that trigger state changes in Bloc.', 'tip': 'Events are usually user actions.'},
    {'question': 'What are States in Bloc?', 'answer': 'States are outputs from Bloc that represent UI at a moment.', 'tip': 'Use immutable classes for states.'},
    {'question': 'What is Cubit?', 'answer': 'A simpler version of Bloc without events.', 'tip': 'Cubit is easier for small state management.'},
    {'question': 'What is Riverpod ProviderScope?', 'answer': 'A widget that stores all the providers for the app.', 'tip': 'Wrap your app with ProviderScope.'},
    {'question': 'What is StateNotifier?', 'answer': 'A class that notifies listeners when state changes.', 'tip': 'Used with Riverpod for controlled state management.'},
    {'question': 'What is HydratedBloc?', 'answer': 'Bloc that persists state to local storage.', 'tip': 'Useful for saving app settings.'},
    {'question': 'How to test Bloc?', 'answer': 'Use bloc_test package to write unit tests for events and states.', 'tip': 'Testing ensures correct logic.'},
    {'question': 'What is Immutable state?', 'answer': 'State objects that cannot be changed after creation.', 'tip': 'Helps avoid unexpected bugs.'},
    {'question': 'Best practices in advanced state?', 'answer': 'Keep state modular, use dependency injection, avoid rebuilding whole UI unnecessarily.', 'tip': 'Follow SOLID principles.'},
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(hardQuestions.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = hardQuestions.length;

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
              'STATE MANAGEMENT - STAGE 03',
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
                      hardQuestions[index]['question']!,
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
                        hardQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(hardQuestions[index]['tip']!),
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