import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfileApp());
}

class MyProfileApp extends StatelessWidget {
  const MyProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Pribadi',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        brightness: Brightness.light,
        fontFamily: 'Roboto',
      ),
      home: const ProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    // Responsive padding based on screen size
    final double horizontalPadding = MediaQuery.of(context).size.width * 0.05;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Pribadi'),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(
          horizontal: horizontalPadding,
          vertical: 20,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Profile Header
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(
                'assets/images/foto formal almet.jpg',
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'Putri Jasmine H',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            Text(
              'Flutter Developer',
              style: TextStyle(fontSize: 18, color: Colors.grey[700]),
            ),
            const SizedBox(height: 24),

            // About Me Section
            SectionTitle(title: 'About Me'),
            const SizedBox(height: 8),
            const Text(
              'Saya adalah seorang Flutter Developer yang bersemangat dengan pengalaman membangun aplikasi mobile yang menarik dan responsif. Saya suka belajar teknologi baru.',
              style: TextStyle(fontSize: 16, height: 1.4),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),

            // Skills Section
            SectionTitle(title: 'Skills'),
            const SizedBox(height: 12),
            SkillProgress(skill: 'Flutter', level: 0.8),
            SkillProgress(skill: 'Dart', level: 0.6),
            SkillProgress(skill: 'UI/UX Design', level: 0.7),
            const SizedBox(height: 24),

            // Contact Section
            SectionTitle(title: 'Contact'),
            const SizedBox(height: 12),
            ContactInfo(icon: Icons.email, contactText: 'jasmine@gmail.com'),
            ContactInfo(icon: Icons.phone, contactText: '+62 812 3456 7890'),
            ContactInfo(
              icon: Icons.location_on,
              contactText: 'Samarinda, Indonesia, Kalimantan Timur',
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 22,
          fontWeight: FontWeight.bold,
          color: Colors.blueAccent,
        ),
      ),
    );
  }
}

class SkillProgress extends StatelessWidget {
  final String skill;
  final double level; // 0.0 - 1.0

  const SkillProgress({super.key, required this.skill, required this.level});

  @override
  Widget build(BuildContext context) {
    final percent = (level * 100).toInt();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          SizedBox(
            width: 80,
            child: Text(skill, style: const TextStyle(fontSize: 16)),
          ),
          Expanded(
            child: LinearProgressIndicator(
              value: level,
              minHeight: 10,
              backgroundColor: Colors.grey[300],
              color: Colors.blueAccent,
            ),
          ),
          const SizedBox(width: 12),
          Text('$percent%', style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}

class ContactInfo extends StatelessWidget {
  final IconData icon;
  final String contactText;

  const ContactInfo({super.key, required this.icon, required this.contactText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: Colors.blueAccent),
          const SizedBox(width: 12),
          Text(contactText, style: const TextStyle(fontSize: 16)),
        ],
      ),
    );
  }
}

class PortfolioCard extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;

  const PortfolioCard({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                imageUrl,
                width: 80,
                height: 80,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: 80,
                    height: 80,
                    color: Colors.grey[300],
                    child: const Icon(
                      Icons.broken_image,
                      size: 40,
                      color: Colors.grey,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: const TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
