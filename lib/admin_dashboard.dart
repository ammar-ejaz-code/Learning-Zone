import 'package:learning_zone/settings_page.dart';
import 'package:learning_zone/admin_profile.dart';
import 'package:learning_zone/student_results.dart';
import 'package:learning_zone/manage_quizzes.dart';
import 'package:learning_zone/manage_students.dart';
import 'package:learning_zone/manage_courses.dart';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  void openPage(BuildContext context, String title) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => FeaturePage(title: title),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),

      appBar: AppBar(
        title: const Text(
          'Admin Dashboard',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: const Color(0xFF006400),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Colors.white),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();

              if (!context.mounted) return;

              Navigator.of(context).popUntil(
                (route) => route.isFirst,
              );
            },
          ),
        ],
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Welcome, Admin!',
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Color(0xFF006400),
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              'Manage your Learning Zone application.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 25),

            Expanded(
              child: GridView.count(
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                children: [
                  dashboardCard(
                    context,
                    Icons.people,
                    'Manage Students',
                  ),

                  dashboardCard(
                    context,
                    Icons.menu_book,
                    'Manage Courses',
                  ),

                  dashboardCard(
                    context,
                    Icons.quiz,
                    'Manage Quizzes',
                  ),

                  dashboardCard(
                    context,
                    Icons.bar_chart,
                    'Student Results',
                  ),

                  dashboardCard(
                    context,
                    Icons.person,
                    'Admin Profile',
                  ),

                  dashboardCard(
                    context,
                    Icons.settings,
                    'Settings',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget dashboardCard(
    BuildContext context,
    IconData icon,
    String title,
  ) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: InkWell(
        borderRadius: BorderRadius.circular(20),


onTap: () {
  if (title == 'Manage Students') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ManageStudents(),
      ),
    );
  } else if (title == 'Manage Courses') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ManageCourses(),
      ),
    );
  } else if (title == 'Manage Quizzes') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const ManageQuizzes(),
      ),
    );
  } else if (title == 'Student Results') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const StudentResults(),
      ),
    );
  } else if (title == 'Admin Profile') {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const AdminProfile(),
      ),
    );
  } else if (title == 'Settings') {
  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => const SettingsPage(),
    ),
  );
}
 else {
    openPage(context, title);
  }
},


        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 45,
              color: const Color(0xFF008000),
            ),

            const SizedBox(height: 12),

            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Temporary feature page

class FeaturePage extends StatelessWidget {
  final String title;

  const FeaturePage({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          title,
          style: const TextStyle(color: Colors.white),
        ),
        backgroundColor: const Color(0xFF006400),
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      body: Center(
        child: Text(
          '$title Page',
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF006400),
          ),
        ),
      ),
    );
  }
}
