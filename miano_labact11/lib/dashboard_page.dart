import 'package:flutter/material.dart';

import 'image_upload_page.dart';
import 'student_crud_page.dart';

class DashboardPage extends StatelessWidget {
  final String username;

  const DashboardPage({super.key, required this.username});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Dashboard')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Icon(Icons.dashboard, size: 80, color: Colors.indigo),
          SizedBox(height: 20),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => ImageUploadPage()),
              );
            },
            icon: Icon(Icons.cloud_upload),
            label: Text('Upload Image'),
          ),

          ElevatedButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (context) => StudentCrudPage()),
              );
            },
            icon: Icon(Icons.storage),
            label: Text('Manage Student Records'),
          ),

          SizedBox(height: 16),

          Text(
            'Welcome, $username!',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 12),

          Text(
            'Explore your student application using '
            'the navigation bar below.',
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),

          const Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.calculate),
                  title: Text('Calculator'),
                  subtitle: Text('Perform basic arithmetic operations.'),
                ),
                Divider(height: 1),

                ListTile(
                  leading: Icon(Icons.people),
                  title: Text('Social'),
                  subtitle: Text('Create posts, like posts, and add comments.'),
                ),
                Divider(height: 1),

                ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                  subtitle: Text('View student information and log out.'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
