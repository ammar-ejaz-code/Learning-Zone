import 'package:flutter/material.dart';
import 'flutter_course.dart';

class FlutterMedium extends StatefulWidget {
  const FlutterMedium({super.key});

  @override
  State<FlutterMedium> createState() => _FlutterMediumState();
}

class _FlutterMediumState extends State<FlutterMedium> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> mediumQuestions = [
    {
      'question': 'What is the difference between StatefulWidget and StatelessWidget?',
      'answer':
      'A StatelessWidget is immutable and its UI only rebuilds when parent data changes. A StatefulWidget maintains its own state and the UI updates whenever setState() is called.',
      'tip': 'Use StatefulWidget if the UI changes with data.'
    },
    {
      'question': 'What does BuildContext do?',
      'answer':
      'BuildContext is a reference to the widget tree. It allows a widget to access its parent, theme, size, and navigator.',
      'tip': 'Avoid using context for async tasks outside the build() method.'
    },
    {
      'question': 'Difference between Navigator push and pushReplacement?',
      'answer':
      'push() opens a new screen and keeps the previous one in the stack. pushReplacement() removes the previous screen and shows the new one.',
      'tip': 'Use pushReplacement() after login for best results.'
    },
    {
      'question': 'Why does Column overflow happen?',
      'answer':
      'A Column takes infinite height. If the total height of its children exceeds the screen height, overflow occurs.',
      'tip': 'Wrap Column in SingleChildScrollView to fix overflow issues.'
    },
    {
      'question': 'When to use FutureBuilder?',
      'answer':
      'FutureBuilder is used to load async data such as API calls or database reads. It builds UI according to the future\'s state.',
      'tip': 'Always include loading and error UI inside FutureBuilder.'
    },
    {
      'question': 'Why can setState be slow?',
      'answer':
      'If there are heavy operations, large UI trees, or very frequent setState calls inside a widget, performance can drop.',
      'tip': 'Separate business logic from UI using Provider or BLoC.'
    },
    {
      'question': 'What is the benefit of ListView.builder?',
      'answer':
      'ListView.builder only builds visible items, so it uses very little memory.',
      'tip': 'Always use ListView.builder for large lists.'
    },
    {
      'question': 'What is the purpose of Keys?',
      'answer':
      'Keys tell Flutter which widget is the same and which has changed. They are helpful in animations, forms, and dynamic lists.',
      'tip': 'Use UniqueKey or ValueKey in dynamic lists.'
    },
    {
      'question': 'When is initState called?',
      'answer':
      'initState is called when a widget is first mounted on the screen. It runs only once.',
      'tip': 'Start async tasks in initState as a best practice.'
    },
    {
      'question': 'What is the use of ThemeData?',
      'answer':
      'ThemeData manages app colors, fonts, and visual styling globally. It allows changing the entire UI look from a single place.',
      'tip': 'Switching between Dark/Light mode is easy using ThemeData.'
    },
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
                Navigator.pushReplacement(
                  context,
                 // MaterialPageRoute(builder: (context) => FlutterCourse()),
                  MaterialPageRoute(builder: (context) => const FlutterCourse()),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER MEDIUM - STAGE 02',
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
              BoxShadow(
                  color: Colors.grey, blurRadius: 4, offset: Offset(2, 2)),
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
                'Summary – $itemCount Medium Concepts\nYe topics Flutter ke lifecycle, navigation, async aur UI rendering me strong banate hain.',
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
