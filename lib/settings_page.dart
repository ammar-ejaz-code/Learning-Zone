
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  static const Color primaryColor = Color(0xFF008000);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),

      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: primaryColor,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          const Text(
            'Application Settings',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: primaryColor,
            ),
          ),

          const SizedBox(height: 20),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.info,
                color: primaryColor,
              ),
              title: const Text('About Learning Zone'),
              subtitle: const Text(
                'Learn more about our application',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                showInfo(
                  context,
                  'About Learning Zone',
                  'Learning Zone is an educational application '
                  'where students can explore courses, '
                  'attempt quizzes and check their results.',
                );
              },
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.privacy_tip,
                color: primaryColor,
              ),
              title: const Text('Privacy Policy'),
              subtitle: const Text(
                'View privacy information',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                showInfo(
                  context,
                  'Privacy Policy',
                  'Learning Zone respects user privacy. '
                  'Please add your complete privacy policy '
                  'before publishing the application.',
                );
              },
            ),
          ),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.contact_mail,
                color: primaryColor,
              ),
              title: const Text('Contact Information'),
              subtitle: const Text(
                'Contact application support',
              ),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                showInfo(
                  context,
                  'Contact Information',
                  'Please contact the Learning Zone administration '
                  'for assistance.',
                );
              },
            ),
          ),

          Card(
            child: const ListTile(
              leading: Icon(
                Icons.system_update,
                color: primaryColor,
              ),
              title: Text('App Version'),
              subtitle: Text('Version 1.0.0'),
            ),
          ),

          const SizedBox(height: 30),

          const Center(
            child: Text(
              'Learning Zone',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: primaryColor,
              ),
            ),
          ),

          const SizedBox(height: 5),

          const Center(
            child: Text(
              'Learn • Practice • Succeed',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void showInfo(
    BuildContext context,
    String title,
    String message,
  ) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text(
              'Close',
              style: TextStyle(color: primaryColor),
            ),
          ),
        ],
      ),
    );
  }
}
