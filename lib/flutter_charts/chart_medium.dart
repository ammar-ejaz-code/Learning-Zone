import 'package:flutter/material.dart';
import 'chart_course.dart';

class ChartMedium extends StatefulWidget {
  const ChartMedium({super.key});

  @override
  State<ChartMedium> createState() => _ChartMediumState();
}

class _ChartMediumState extends State<ChartMedium> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> chartQuestions = [
    {
      'question': 'What is a stacked bar chart?',
      'answer':
      'A stacked bar chart is a bar chart where multiple data series are stacked on top of each other in a single bar.',
      'tip': 'Useful for showing contribution of multiple values to a total.'
    },
    {
      'question': 'What is a multi-line chart?',
      'answer':
      'A multi-line chart displays two or more lines to compare multiple data series.',
      'tip': 'Great for comparing trends across datasets.'
    },
    {
      'question': 'How to animate chart updates?',
      'answer':
      'Most chart packages support animations via animation properties or setState updates.',
      'tip': 'Animations make charts more engaging.'
    },
    {
      'question': 'What are chart legends?',
      'answer':
      'Legends describe different data series using colors or symbols.',
      'tip': 'Legends help users understand chart data.'
    },
    {
      'question': 'How to add axis labels?',
      'answer':
      'Axis labels are added using title or label properties in chart packages.',
      'tip': 'Clear axis labels improve readability.'
    },
    {
      'question': 'What is a grid in charts?',
      'answer':
      'Grids are reference lines that help users read values accurately.',
      'tip': 'Use grids lightly to avoid clutter.'
    },
    {
      'question': 'How to handle chart interactions?',
      'answer':
      'Touch, zoom, and pan interactions are handled via callbacks in chart libraries.',
      'tip': 'Enable only necessary interactions.'
    },
    {
      'question': 'What is a radar chart?',
      'answer':
      'A radar chart visualizes multivariate data in a circular format.',
      'tip': 'Useful for performance comparisons.'
    },
    {
      'question': 'How to customize chart colors?',
      'answer':
      'Chart colors can be customized via color properties.',
      'tip': 'Keep colors consistent with app theme.'
    },
    {
      'question': 'How to add tooltips in charts?',
      'answer':
      'Tooltips show extra information when user interacts with chart elements.',
      'tip': 'Tooltips enhance data understanding.'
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
              'FLUTTER CHARTS - STAGE 02',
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