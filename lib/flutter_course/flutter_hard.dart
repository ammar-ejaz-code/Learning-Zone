import 'package:flutter/material.dart';
import 'flutter_course.dart';

class FlutterHard extends StatefulWidget {
  const FlutterHard({super.key});

  @override
  State<FlutterHard> createState() => _FlutterHardState();
}

class _FlutterHardState extends State<FlutterHard> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> hardQuestions = [
    {
      'question': 'Explain Flutter rendering pipeline.',
      'answer':
      'Flutter uses a layered architecture: Widget -> Element -> RenderObject. Widgets describe UI, Elements hold state, and RenderObjects handle layout & painting efficiently.',
      'tip': 'Understanding this helps optimize performance and debug UI issues.'
    },
    {
      'question': 'What is InheritedWidget and why use it?',
      'answer':
      'InheritedWidget allows data to propagate down the widget tree efficiently. Widgets listening to it rebuild only when data changes.',
      'tip': 'Useful for global state management without Provider/BLoC.'
    },
    {
      'question': 'Difference between Future, Stream, and Isolate?',
      'answer':
      'Future = single async result, Stream = multiple async results, Isolate = separate memory thread for heavy CPU tasks.',
      'tip': 'Use Isolate for CPU-intensive work to avoid jank.'
    },
    {
      'question': 'What is BuildContext scope and limitations?',
      'answer':
      'BuildContext points to location in widget tree. Some widgets (like Scaffold.of) require context below the Scaffold. Using context before initState or outside build can cause errors.',
      'tip': 'Pass context carefully, especially in async callbacks.'
    },
    {
      'question': 'Explain RenderObject and CustomPaint usage.',
      'answer':
      'RenderObject defines how a widget is laid out, painted, and hit-tested. CustomPaint allows drawing graphics directly by implementing a custom painter.',
      'tip': 'Use CustomPaint for charts, games, and animations needing low-level control.'
    },
    {
      'question': 'What is Flutter layer tree optimization?',
      'answer':
      'Flutter caches composited layers to minimize repaints. Only layers with changed content are redrawn, improving performance.',
      'tip': 'Use RepaintBoundary to optimize complex UI sections.'
    },
    {
      'question': 'Explain GlobalKey and its drawbacks.',
      'answer':
      'GlobalKey allows accessing widget state from anywhere. Excessive use can hurt performance and break tree optimizations.',
      'tip': 'Use sparingly, prefer local state or state management solutions.'
    },
    {
      'question': 'Difference between hot reload, hot restart, and full restart?',
      'answer':
      'Hot reload = preserves state, reloads UI. Hot restart = clears state, reloads app. Full restart = terminates and restarts app process.',
      'tip': 'Use hot reload during UI tweaks; hot restart when state reset needed.'
    },
    {
      'question': 'Flutter async error handling with Zones?',
      'answer':
      'Zones intercept unhandled asynchronous errors globally. Flutter uses them internally for error tracking and logging.',
      'tip': 'Custom zones can help in advanced debugging or error reporting.'
    },
    {
      'question': 'Explain Flutter plugin vs package.',
      'answer':
      'Package = Dart code reusable library. Plugin = package with platform-specific native code (Android/iOS) integration.',
      'tip': 'Use plugin when native functionality like camera, sensors, or storage is needed.'
    },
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
              'FLUTTER HARD - STAGE 03',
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
                          fontWeight: FontWeight.bold, color: Colors.green),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      hardQuestions[index]['question']!,
                      style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white),
                    ),
                  ),
                  AnimatedRotation(
                    duration: const Duration(milliseconds: 300),
                    turns: isExpandedList[index] ? 0.5 : 0,
                    child: const Icon(Icons.arrow_drop_down_outlined,
                        size: 35, color: Colors.white),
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
                'Summary – $itemCount Hard Concepts\nAdvanced Flutter topics for complex apps and performance-critical scenarios.',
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
