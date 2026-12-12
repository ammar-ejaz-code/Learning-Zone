
import 'package:flutter/material.dart';
import 'python_course.dart';

class PythonEasy extends StatefulWidget {
  const PythonEasy({super.key});

  @override
  State<PythonEasy> createState() => _PythonEasyState();
}

class _PythonEasyState extends State<PythonEasy> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> pythonQuestions = [
    {
      'question': 'What is Python?',
      'answer':
          'Python is a high-level, interpreted, general-purpose programming language. It is known for its simple syntax and readability.',
      'tip': 'Python is beginner-friendly and easy to learn.'
    },
    {
      'question': 'Who developed Python?',
      'answer':
          'Python was developed by Guido van Rossum and was first released in 1991.',
      'tip': 'Guido van Rossum is known as the creator of Python.'
    },
    {
      'question': 'What are Python variables?',
      'answer':
          'Variables are used to store data values in a program. In Python, variables are created when you assign a value to them.',
      'tip': 'Example: name = "Ammar"'
    },
    {
      'question': 'What are Python data types?',
      'answer':
          'Python has different data types such as int, float, str, bool, list, tuple, dictionary, and set.',
      'tip': 'Use type() to check the data type of a value.'
    },
    {
      'question': 'What is the print() function?',
      'answer':
          'The print() function is used to display output on the screen. It can display text, numbers, and variable values.',
      'tip': 'Example: print("Hello World")'
    },
    {
      'question': 'What is the input() function?',
      'answer':
          'The input() function is used to take information from the user. By default, the input is returned as a string.',
      'tip': 'Example: name = input("Enter your name: ")'
    },
    {
      'question': 'How do you write comments in Python?',
      'answer':
          'Comments are used to explain code. Python uses the hash symbol (#) to write single-line comments.',
      'tip': 'Example: # This is a comment'
    },
    {
      'question': 'What is indentation in Python?',
      'answer':
          'Indentation means spaces at the beginning of a code line. Python uses indentation to define blocks of code.',
      'tip': 'Python commonly uses four spaces for indentation.'
    },
    {
      'question': 'What is a string in Python?',
      'answer':
          'A string is a sequence of characters used to store text. Strings can be written using single or double quotation marks.',
      'tip': 'Example: name = "Python"'
    },
    {
      'question': 'What is the difference between int and float?',
      'answer':
          'int is used for whole numbers, while float is used for decimal numbers. For example, 10 is an integer and 10.5 is a float.',
      'tip': 'Example: age = 20 and price = 10.5'
    },
  ];

  @override
  void initState() {
    super.initState();
    isExpandedList =
        List.generate(pythonQuestions.length, (index) => false);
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
              icon: const Icon(
                Icons.arrow_back,
                color: Colors.white,
              ),
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const PythonCourse(),
                  ),
                );
              },
            ),
            const CircleAvatar(
              radius: 20,
              backgroundImage: AssetImage('assets/pic7.png'),
            ),
            const SizedBox(width: 10),
            const Expanded(
              child: Text(
                'PYTHON BASICS - STAGE 01',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 18,
                ),
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            ...List.generate(
              pythonQuestions.length,
              (index) => _buildQuestionCard(index),
            ),
            const SizedBox(height: 20),
            _buildSummaryCard(),
          ],
        ),
      ),
    );
  }

  Widget _buildQuestionCard(int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isExpandedList[index] =
                !isExpandedList[index];
          });
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF006400),
                Color(0xFF03C03C),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            boxShadow: const [
              BoxShadow(
                color: Colors.grey,
                blurRadius: 4,
                offset: Offset(2, 2),
              ),
            ],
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
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      pythonQuestions[index]['question']!,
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
                  padding: const EdgeInsets.only(top: 12),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const Divider(color: Colors.white70),

                      Text(
                        pythonQuestions[index]['answer']!,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.green[50],
                          borderRadius:
                              BorderRadius.circular(10),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.lightbulb_outline,
                              color: Colors.amber,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                pythonQuestions[index]['tip']!,
                                style: TextStyle(
                                  color: Colors.green[800],
                                  fontStyle: FontStyle.italic,
                                ),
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
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 10,
      ),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFF006400),
              Color(0xFF03C03C),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            const Icon(
              Icons.check_circle,
              color: Colors.white,
              size: 28,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Summary - ${pythonQuestions.length} Basic Concepts\nYou have learned the fundamental concepts of Python programming language.',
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
