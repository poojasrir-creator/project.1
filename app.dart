import 'package:flutter/material.dart';

// Change these to your own (or fictional) details.
const String name = 'Priya Raman';
const String role = 'App Development Intern';
const String email = 'priya.raman@example.com';
const String phone = '+91 90000 00000';
const String city = 'Chennai, India';

const Color teal = Color(0xFF0F5C5C);
const Color marigold = Color(0xFFF2B134);
const Color paleTeal = Color(0xFFE8F1F0);

void main() => runApp(const ProfileApp());

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: teal),
      home: Scaffold(
        backgroundColor: paleTeal,
        appBar: AppBar(
          title: const Text('Profile'),
          backgroundColor: teal,
          foregroundColor: Colors.white,
        ),
        // Scrolling prevents overflow on short screens.
        body: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            // The card never gets wider than 380.
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 380),
              child: const ProfileCard(),
            ),
          ),
        ),
      ),
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  // Turns "Priya Raman" into "PR".
  String get initials => name
      .trim()
      .split(RegExp(r'\s+'))
      .take(2)
      .map((word) => word[0].toUpperCase())
      .join();

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Coloured header with avatar, name and role
          Container(
            color: teal,
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 44,
                  backgroundColor: marigold,
                  child: Text(
                    initials,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: teal,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  name,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 4),
                const Text(
                  role,
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, color: Colors.white70),
                ),
              ],
            ),
          ),
          // Contact details
          const Padding(
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                ContactRow(icon: Icons.email_outlined, text: email),
                ContactRow(icon: Icons.phone_outlined, text: phone),
                ContactRow(icon: Icons.location_on_outlined, text: city),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ContactRow extends StatelessWidget {
  const ContactRow({super.key, required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: paleTeal,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: teal),
          const SizedBox(width: 12),
          // Expanded lets long text wrap on narrow screens.
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
