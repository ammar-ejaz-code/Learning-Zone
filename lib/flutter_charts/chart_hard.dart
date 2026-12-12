import 'package:flutter/material.dart';
import 'chart_course.dart';

class ChartHard extends StatefulWidget {
  const ChartHard({super.key});

  @override
  State<ChartHard> createState() => _ChartHardState();
}

class _ChartHardState extends State<ChartHard> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> chartQuestions = [
    {
      'question': 'How to implement a real-time chart in Flutter?',
      'answer':
      'Use Streams or state management to feed live data into charts. Packages like fl_chart allow updating chart data dynamically.',
      'tip': 'Use StreamBuilder for clean real-time updates.'
    },
    {
      'question': 'What is a Candlestick chart?',
      'answer':
      'A candlestick chart is used in finance to represent price movement over time.',
      'tip': 'Commonly used in trading and stock apps.'
    },
    {
      'question': 'How to combine multiple chart types?',
      'answer':
      'Some chart libraries allow mixing bar, line, and scatter charts in a single view.',
      'tip': 'Refer to package documentation for mixed chart support.'
    },
    {
      'question': 'How to zoom and pan charts?',
      'answer':
      'Enable pinch-zoom and drag-pan gestures using chart interaction settings.',
      'tip': 'Interactivity improves data exploration.'
    },
    {
      'question': 'What is a Heatmap chart?',
      'answer':
      'A heatmap uses color intensity to represent values across a matrix.',
      'tip': 'Ideal for spotting patterns quickly.'
    },
    {
      'question': 'How to add annotations in charts?',
      'answer':
      'Annotations can be added using labels, markers, or shapes provided by chart packages.',
      'tip': 'Highlight important data points using annotations.'
    },
    {
      'question': 'What is a Polar chart?',
      'answer':
      'A polar chart plots values on a circular coordinate system.',
      'tip': 'Useful for angular and circular datasets.'
    },
    {
      'question': 'How to handle large datasets?',
      'answer':
      'Use sampling, lazy loading, or optimized rendering techniques.',
      'tip': 'Performance optimization is essential.'
    },
    {
      'question': 'How to customize tooltips?',
      'answer':
      'Most chart packages support fully customizable tooltip widgets.',
      'tip': 'Custom tooltips improve clarity.'
    },
    {
      'question': 'How to export chart images?',
      'answer':
      'Wrap chart in RepaintBoundary and convert widget to image.',
      'tip': 'Useful for reports and sharing.'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList = List.generate(chartQuestions.length, (_) => false);
  }

  @override
  Widget build(BuildContext context) {
    final itemCount = chartQuestions.length;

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
                  MaterialPageRoute(builder: (context) => const FlutterChartCourse()),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER CHARTS - STAGE 03',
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
                      chartQuestions[index]['question']!,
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
                        chartQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 10),
                      _tipBox(chartQuestions[index]['tip']!),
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
                'Summary - $itemCount Chart Concepts\nThese concepts are essential for building a strong foundation in Flutter Charts.',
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