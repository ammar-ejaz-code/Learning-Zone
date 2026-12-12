import 'package:learning_zone/flutter_course/flutter_course.dart';
import 'package:learning_zone/statemanagement_course/state_course.dart';
import 'package:learning_zone/flutter_charts/chart_course.dart';
import 'package:learning_zone/dart_course/dart_course.dart';
import 'package:learning_zone/python_course/python_course.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class StudentDashboard extends StatefulWidget {
  const StudentDashboard({super.key});

  @override
  State<StudentDashboard> createState() =>
      _StudentDashboardState();
}

class _StudentDashboardState extends State<StudentDashboard> {
  static const Color primaryColor = Color(0xFF008000);

  int selectedIndex = 0;

  Stream<QuerySnapshot<Map<String, dynamic>>> get coursesStream {
  return FirebaseFirestore.instance
      .collection('courses')
      .where('isActive', isEqualTo: true)
      .snapshots();
}

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.of(context).popUntil(
      (route) => route.isFirst,
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F5),

      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text(
          'HOME',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: const Padding(
          padding: EdgeInsets.all(8),
          child: CircleAvatar(
            backgroundColor: Colors.white24,
            child: Icon(
              Icons.school,
              color: Colors.white,
            ),
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            icon: const CircleAvatar(
              backgroundColor: Colors.white,
              child: Icon(
                Icons.person,
                color: primaryColor,
              ),
            ),
            onSelected: (value) {
              if (value == 'profile') {
                showDialog(
                  context: context,
                  builder: (context) => AlertDialog(
                    title: const Text('Student Profile'),
                    content: Text(
                      user?.email ?? 'No email available',
                    ),
                    actions: [
                      TextButton(
                        onPressed: () =>
                            Navigator.pop(context),
                        child: const Text('Close'),
                      ),
                    ],
                  ),
                );
              } else if (value == 'logout') {
                logout();
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(
                value: 'profile',
                child: Text('My Profile'),
              ),
              const PopupMenuItem(
                value: 'logout',
                child: Text('Logout'),
              ),
            ],
          ),
        ],
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: [
          homePage(),
          coursesPage(),
          profilePage(user?.email ?? 'No email'),
        ],
      ),

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.explore),
            label: 'Courses',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
Widget coursesList() {
  return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
    stream: coursesStream,
    builder: (context, snapshot) {

      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Center(
          child: CircularProgressIndicator(
            color: primaryColor,
          ),
        );
      }

      if (snapshot.hasError) {
        return const Center(
          child: Text('Error loading courses'),
        );
      }

      if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
        return const Center(
          child: Text('No courses available yet.'),
        );
      }

      return Column(
        children: snapshot.data!.docs.map((doc) {
          final data = doc.data();
          final title = data['title'] ?? 'Untitled Course';

          IconData courseIcon = Icons.menu_book;

          if (title == 'Dart') {
            courseIcon = Icons.code;
          } else if (title == 'Flutter') {
            courseIcon = Icons.phone_android;
          } else if (title == 'Python') {
            courseIcon = Icons.terminal;
          } else if (title == 'State Management') {
            courseIcon = Icons.settings;
          } else if (title == 'Flutter Charts') {
            courseIcon = Icons.bar_chart;
          }
          return courseCard(
  context,
  {
    'title': title,
    'description': data['description'] ?? '',
    'icon': courseIcon,
  },
);
        }).toList(),
      );
    },
  );
}
  Widget homePage() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 15),

          // Daily Quiz
          Container(
            margin: const EdgeInsets.symmetric(
              horizontal: 15,
            ),
            width: double.infinity,
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                Container(
                  height: 150,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFF006400),
                        Color(0xFF00C853),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: const Center(
                    child: Text(
                      'DAILY QUIZ',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  '🎯 Daily Quiz',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  'Test your knowledge on daily basis',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 15,
                  ),
                  textAlign: TextAlign.center,
                ),

                const SizedBox(height: 20),

                SizedBox(
                  width: 200,
                  height: 48,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: () {
                      ScaffoldMessenger.of(context)
                          .showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Daily Quiz will be connected soon.',
                          ),
                        ),
                      );
                    },
                    child: const Text(
                      'Start Quiz',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                'Available Courses',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: primaryColor,
                ),
              ),
            ),
          ),

          const SizedBox(height: 10),

          coursesList(),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }

Widget coursesPage() {
  return ListView(
    padding: const EdgeInsets.all(15),
    children: [
      const Text(
        'All Courses',
        style: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
      ),
      const SizedBox(height: 15),
      coursesList(),
    ],
  );
}
  Widget profilePage(String email) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const CircleAvatar(
            radius: 50,
            backgroundColor: Color(0xFFDDF0DD),
            child: Icon(
              Icons.person,
              size: 60,
              color: primaryColor,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            'Student Profile',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          Text(email),

          const SizedBox(height: 25),

          ElevatedButton.icon(
            onPressed: logout,
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              foregroundColor: Colors.white,
            ),
          ),
        ],
      ),
    );
  }
}

  Widget courseCard(BuildContext context, Map<String, dynamic> course) {
  return Container(
    margin: const EdgeInsets.only(
      bottom: 15,
      left: 15,
      right: 15,
    ),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Color(0xFF006400),
          Color(0xFF00C853),
        ],
      ),
      borderRadius: BorderRadius.circular(20),
      boxShadow: const [
        BoxShadow(
          color: Colors.black12,
          blurRadius: 5,
          offset: Offset(0, 3),
        ),
      ],
    ),
    child: ListTile(
      contentPadding: const EdgeInsets.all(18),

      leading: Icon(
        course['icon'],
        color: Colors.white,
        size: 45,
      ),

      title: Text(
        course['title'],
        style: const TextStyle(
          color: Colors.white,
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),

      subtitle: Padding(
        padding: const EdgeInsets.only(top: 8),
        child: Text(
          course['description'],
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
          ),
        ),
      ),

      trailing: const Icon(
        Icons.arrow_forward,
        color: Colors.white,
      ),

      onTap: () {
        if (course['title'] == 'Dart') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DartCourse(),
            ),
          );
        } else if (course['title'] == 'Python') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PythonCourse(),
            ),
          );
        } else if (course['title'] == 'Flutter') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const FlutterCourse(),
            ),
          );
        } else if (course['title'] == 'State Management') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StateManagementCourse(),
            ),
          );
        } else if (course['title'] == 'Flutter Charts') {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FlutterChartCourse(),
            ),
          );
        }
      },
    ),
  );
}
