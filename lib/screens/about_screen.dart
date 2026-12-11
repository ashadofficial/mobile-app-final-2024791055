import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFFE5EDF7),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(children: [
              const CircleAvatar(radius: 36, child: Icon(Icons.person, size: 36)),
              const SizedBox(height: 16),
              const Text('Ashadullah Md.', textAlign: TextAlign.center,
                style: TextStyle(color: Color(0xFF173451), fontSize: 21, fontWeight: FontWeight.bold)),
              const Text('Student Developer', style: TextStyle(color: Colors.black54)),
            ]),
          ),
          const SizedBox(height: 20),
          const Card(elevation: 0, color: Colors.white, child: Column(children: [
            ListTile(leading: Icon(Icons.badge_outlined), title: Text('2024791055'), subtitle: Text('Student ID')),
            Divider(height: 1),
            ListTile(leading: Icon(Icons.school_outlined), title: Text('Global IT Engineering'), subtitle: Text('Department')),
            Divider(height: 1),
            ListTile(leading: Icon(Icons.location_city), title: Text('Kyungsung University'), subtitle: Text('University')),
          ])),
          const SizedBox(height: 20),
          const Center(child: Text('Ashad Recipe Explorer  •  v1.0.0')),
        ],
      ),
    );
  }
}
