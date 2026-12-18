
import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          // Profile Section
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFE5EDF7),
              borderRadius: BorderRadius.circular(12),
            ),

            child: Column(
              children: [

                const CircleAvatar(
                  radius: 45,
                  backgroundImage: AssetImage(
                    'assets/images/profile.jpg',
                  ),
                ),

                const SizedBox(height: 16),

                const Text(
                  'Ashadullah Md',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Color(0xFF173451),
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                const Text(
                  'Global IT Engineering Student',
                  style: TextStyle(
                    color: Colors.black54,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          // Student Information
          const Card(
            elevation: 0,
            color: Colors.white,

            child: Column(
              children: [

                ListTile(
                  leading: Icon(Icons.badge_outlined),
                  title: Text('2024791055'),
                  subtitle: Text('Student ID'),
                ),

                Divider(height: 1),

                ListTile(
                  leading: Icon(Icons.school_outlined),
                  title: Text('Global IT Engineering'),
                  subtitle: Text('Department'),
                ),

                Divider(height: 1),

                ListTile(
                  leading: Icon(Icons.location_city),
                  title: Text('Kyungsung University'),
                  subtitle: Text('University'),
                ),

                Divider(height: 1),

                ListTile(
                  leading: Icon(Icons.location_on_outlined),
                  title: Text('Busan, South Korea'),
                  subtitle: Text('Location'),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          const Center(
            child: Text(
              'Ashad Recipe Explorer  •  v1.0.0',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

