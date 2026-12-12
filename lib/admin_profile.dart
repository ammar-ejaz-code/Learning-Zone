
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminProfile extends StatelessWidget {
  const AdminProfile({super.key});

  static const Color primaryColor = Color(0xFF008000);

  Future<void> changePassword(BuildContext context) async {
    final user = FirebaseAuth.instance.currentUser;

    if (user?.email == null) return;

    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: user!.email!,
      );

      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Password reset email sent!'),
        ),
      );
    } catch (e) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error: $e')),
      );
    }
  }

  Future<void> logout(BuildContext context) async {
    await FirebaseAuth.instance.signOut();

    if (!context.mounted) return;

    Navigator.of(context).popUntil((route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return Scaffold(
      backgroundColor: const Color(0xFFF1F8F2),
      appBar: AppBar(
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        title: const Text(
          'Admin Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 25),

            const CircleAvatar(
              radius: 55,
              backgroundColor: Color(0xFFDDF0DD),
              child: Icon(
                Icons.admin_panel_settings,
                size: 65,
                color: primaryColor,
              ),
            ),

            const SizedBox(height: 15),

            const Text(
              'Administrator',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 5),

            Text(
              user?.email ?? 'No email available',
              style: const TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.person,
                  color: primaryColor,
                ),
                title: const Text('Ammar'),
                subtitle: Text(
                  user?.displayName ?? 'Administrator',
                ),
              ),
            ),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.email,
                  color: primaryColor,
                ),
                title: const Text('Email Address'),
                subtitle: Text(
                  user?.email ?? 'Not available',
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.lock_reset,
                  color: primaryColor,
                ),
                title: const Text('Change Password'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () => changePassword(context),
              ),
            ),

            const SizedBox(height: 12),

            Card(
              child: ListTile(
                leading: const Icon(
                  Icons.logout,
                  color: Colors.red,
                ),
                title: const Text(
                  'Logout',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () => logout(context),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
