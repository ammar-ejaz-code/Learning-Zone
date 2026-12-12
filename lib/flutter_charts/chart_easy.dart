import 'package:flutter/material.dart';
import 'chart_course.dart';

class ChartEasy extends StatefulWidget {
  const ChartEasy({super.key});

  @override
  State<ChartEasy> createState() => _ChartEasyState();
}

class _ChartEasyState extends State<ChartEasy> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> chartQuestions = [
    {
      'question': 'What is a Chart in Flutter?',
      'answer':
      'A chart is a graphical representation of data. In Flutter, charts are created using packages like fl_chart.',
      'tip': 'Charts help visualize trends clearly.'
    },
    {
      'question': 'Most common chart types?',
      'answer':
      'Bar chart, line chart, and pie chart are commonly used.',
      'tip': 'Choose chart based on data type.'
    },
    {
      'question': 'Popular Flutter chart package?',
      'answer': 'fl_chart is widely used for charts.',
      'tip': 'Check pub.dev for updates.'
    },
    {
      'question': 'How to add a package?',
      'answer':
      'Add dependency in pubspec.yaml and run flutter pub get.',
      'tip': 'Always read documentation.'
    },
    {
      'question': 'What is LineChart?',
      'answer':
      'Displays data points connected by straight lines.',
      'tip': 'Good for time-based data.'
    },
    {
      'question': 'What is BarChart?',
      'answer':
      'Displays values using bars.',
      'tip': 'Good for comparisons.'
    },
    {
      'question': 'What is PieChart?',
      'answer':
      'Shows data as slices of a circle.',
      'tip': 'Best for percentages.'
    },
    {
      'question': 'Are charts interactive?',
      'answer':
      'Yes, touch and tooltip support is available.',
      'tip': 'Improves user experience.'
    },
    {
      'question': 'Can chart style be customized?',
      'answer':
      'Yes, colors, labels, and grid can be customized.',
      'tip': 'Match app theme.'
    },
    {
      'question': 'Dynamic chart update?',
      'answer':
      'Use setState or streams.',
      'tip': 'Streams for live data.'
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
                  MaterialPageRoute(
                      builder: (context) => const FlutterChartCourse()),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Text(
              'FLUTTER CHARTS - STAGE 01',
              style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 20),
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