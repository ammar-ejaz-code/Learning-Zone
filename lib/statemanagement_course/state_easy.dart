import 'package:flutter/material.dart';

class StateEasy extends StatefulWidget {
  const StateEasy({super.key});

  @override
  State<StateEasy> createState() => _StateEasyState();
}

class _StateEasyState extends State<StateEasy> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> stateQuestions = [
    {'question': 'What is State?', 'answer': 'State represents the data or information that can change in a widget during its lifetime.', 'tip': 'State can be local or global.'},
    {'question': 'What is a StatelessWidget?', 'answer': 'A widget that does not change its state once built.', 'tip': 'Used for static UI.'},
    {'question': 'What is a StatefulWidget?', 'answer': 'A widget that can change its state and rebuild its UI.', 'tip': 'Use setState() to update UI.'},
    {'question': 'What is setState()?','answer': 'Method to notify Flutter that the state has changed and the widget needs to rebuild.', 'tip': 'Only call setState inside State class.'},
    {'question': 'Why manage state?', 'answer': 'To keep the UI in sync with underlying data.', 'tip': 'Poor state management causes bugs.'},
    {'question': 'What is local state?', 'answer': 'State that is managed inside a widget.', 'tip': 'Use when state only affects one widget.'},
    {'question': 'What is global state?', 'answer': 'State that can be shared across multiple widgets.', 'tip': 'Use for app-wide settings or data.'},
    {'question': 'What is the difference between State and Props?', 'answer': 'State is mutable and local, Props (properties) are immutable and passed from parent.', 'tip': 'Props are read-only.'},
    {'question': 'What is State lifting?', 'answer': 'Moving state up to a common ancestor to share between widgets.', 'tip': 'Useful for sibling communication.'},
    {'question': 'Common mistakes in state management?', 'answer': 'Overusing setState, not separating UI and logic, improper disposal of controllers.', 'tip': 'Keep code clean and modular.'},
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(stateQuestions.length, (index) => false);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = stateQuestions.length;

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
              'STATE MANAGEMENT - STAGE 01',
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
                      stateQuestions[index]['question']!,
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
                        stateQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(stateQuestions[index]['tip']!),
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