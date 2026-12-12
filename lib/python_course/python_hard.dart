
import 'package:flutter/material.dart';
import 'python_course.dart';

class PythonHard extends StatefulWidget {
  const PythonHard({super.key});

  @override
  State<PythonHard> createState() => _PythonHardState();
}

class _PythonHardState extends State<PythonHard> {
  late List<bool> isExpandedList;

  final List<Map<String, String>> pythonQuestions = [
    {
      'question': 'What is Object-Oriented Programming (OOP)?',
      'answer':
          'OOP is a programming approach based on classes and objects. It supports encapsulation, inheritance, polymorphism, and abstraction.',
      'tip': 'Python supports object-oriented programming.'
    },
    {
      'question': 'What is inheritance in Python?',
      'answer':
          'Inheritance allows a child class to acquire properties and methods from a parent class. It helps with code reuse.',
      'tip': 'Use class Child(Parent): to implement inheritance.'
    },
    {
      'question': 'What is polymorphism?',
      'answer':
          'Polymorphism means one interface can have different implementations. Different classes can use methods with the same name but different behavior.',
      'tip': 'Polymorphism makes code more flexible and reusable.'
    },
    {
      'question': 'What is encapsulation?',
      'answer':
          'Encapsulation is the concept of combining data and methods inside a class and controlling access to internal details.',
      'tip': 'Python uses naming conventions and properties for data access control.'
    },
    {
      'question': 'What is a decorator in Python?',
      'answer':
          'A decorator is a function that modifies or extends the behavior of another function without changing its original source code.\n\nExample:\n@staticmethod\ndef greet():\n    print("Hello")',
      'tip': 'Decorators are commonly used for logging and access control.'
    },
    {
      'question': 'What is a generator in Python?',
      'answer':
          'A generator is a special type of iterator that produces values one at a time using the yield keyword instead of storing all values in memory.',
      'tip': 'Generators are useful when working with large datasets.'
    },
    {
      'question': 'What is the Global Interpreter Lock (GIL)?',
      'answer':
          'In standard GIL-enabled CPython builds, the Global Interpreter Lock is a mechanism that allows only one thread at a time to execute Python bytecode within a process.',
      'tip': 'The GIL affects CPU-bound multithreading in standard CPython.'
    },
    {
      'question': 'What is the difference between shallow copy and deep copy?',
      'answer':
          'A shallow copy creates a new outer object but keeps references to nested objects. A deep copy recursively copies nested objects as well.',
      'tip': 'Use copy.copy() for shallow copies and copy.deepcopy() for deep copies.'
    },
    {
      'question': 'What is a context manager in Python?',
      'answer':
          'A context manager manages resources by setting them up and cleaning them up automatically. It is commonly used with the with statement.\n\nExample:\nwith open("file.txt", "r") as file:\n    data = file.read()',
      'tip': 'The with statement automatically closes files.'
    },
    {
      'question': 'What is a metaclass in Python?',
      'answer':
          'A metaclass is a class whose instances are classes. It controls how classes are created and can customize class creation behavior.',
      'tip': 'The default metaclass in Python is type.'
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
                'PYTHON - STAGE 03',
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
                'Summary - ${pythonQuestions.length} Advanced Concepts\nYou have learned advanced concepts of Python programming.',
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
