
import 'package:flutter/material.dart';
import 'python_course.dart';

class PythonMedium extends StatefulWidget {
  const PythonMedium({super.key});

  @override
  State<PythonMedium> createState() => _PythonMediumState();
}

class _PythonMediumState extends State<PythonMedium> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> pythonQuestions = [
    {
      'question': 'What are conditional statements in Python?',
      'answer':
          'Conditional statements are used to make decisions in a program. Python provides if, elif, and else statements to execute code based on conditions.\n\nExample:\nage = 20\nif age >= 18:\n    print("Adult")\nelse:\n    print("Minor")',
      'tip': 'Use if, elif, and else to control program decisions.'
    },
    {
      'question': 'What are loops in Python?',
      'answer':
          'Loops are used to execute a block of code repeatedly. Python provides two main loops: for loop and while loop.\n\nExample:\nfor i in range(5):\n    print(i)\n\nThis prints numbers from 0 to 4.',
      'tip': 'Use for loops when iterating over a sequence.'
    },
    {
      'question': 'What is a list in Python?',
      'answer':
          'A list is an ordered and mutable collection of elements. It allows duplicate values and can store different data types.\n\nExample:\nfruits = ["Apple", "Banana", "Mango"]\nprint(fruits[0])',
      'tip': 'Lists use square brackets [].'
    },
    {
      'question': 'What is a tuple in Python?',
      'answer':
          'A tuple is an ordered collection of elements that cannot be changed after creation. Tuples allow duplicate values.\n\nExample:\ncolors = ("Red", "Green", "Blue")\nprint(colors[0])',
      'tip': 'Tuples use parentheses () and are immutable.'
    },
    {
      'question': 'What is a dictionary in Python?',
      'answer':
          'A dictionary stores data in key-value pairs. Each key is used to access its corresponding value.\n\nExample:\nstudent = {"name": "Ali", "age": 20}\nprint(student["name"])',
      'tip': 'Dictionaries use curly brackets {}.'
    },
    {
      'question': 'What are Python functions?',
      'answer':
          'A function is a reusable block of code that performs a particular task. Functions are defined using the def keyword.\n\nExample:\ndef greet():\n    print("Hello")\n\ngreet()',
      'tip': 'Functions help avoid repeating the same code.'
    },
    {
      'question': 'What is the difference between break and continue?',
      'answer':
          'The break statement immediately terminates a loop. The continue statement skips the current iteration and moves to the next iteration.',
      'tip': 'break stops the loop, while continue skips one iteration.'
    },
    {
      'question': 'What is a lambda function?',
      'answer':
          'A lambda function is a small anonymous function defined using the lambda keyword. It can contain only one expression.\n\nExample:\nsquare = lambda x: x * x\nprint(square(5))',
      'tip': 'Lambda functions are useful for short operations.'
    },
    {
      'question': 'What is exception handling in Python?',
      'answer':
          'Exception handling manages runtime errors so that a program does not terminate unexpectedly. Python uses try, except, else, and finally blocks.\n\nExample:\ntry:\n    print(10 / 0)\nexcept ZeroDivisionError:\n    print("Cannot divide by zero")',
      'tip': 'Use try-except to handle possible errors safely.'
    },
    {
      'question': 'What is list comprehension in Python?',
      'answer':
          'List comprehension provides a short and readable way to create a new list from an iterable.\n\nExample:\nsquares = [x*x for x in range(5)]\nprint(squares)\n\nOutput: [0, 1, 4, 9, 16]',
      'tip': 'List comprehension makes list creation more concise.'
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
                'PYTHON - STAGE 02',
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
                'Summary - ${pythonQuestions.length} Medium Concepts\nYou have learned intermediate concepts of Python programming.',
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
