import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mohammed\'s CV',
      theme: ThemeData(
        primarySwatch: Colors.brown,
        fontFamily: 'Cairo', // Make sure to add Cairo font to pubspec.yaml
      ),
      home: const CvPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class CvPage extends StatelessWidget {
  const CvPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('السيرة الذاتية - محمد'),
        backgroundColor: const Color.fromARGB(255, 121, 85, 72),
      ),
      body: Directionality(
        textDirection: TextDirection.rtl,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            _buildHeader(),
            _buildSection(title: 'نبذة عني', child: _buildAboutMe()),
            _buildSection(title: 'المعلومات الشخصية', child: _buildPersonalInfo()),
            _buildSection(title: 'المهارات', child: _buildSkills()),
            _buildSection(title: 'اللغات', child: _buildLanguages()),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF8D6E63), Color(0xFF5D4037)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        children: [
          const CircleAvatar(
            radius: 65,
            backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            backgroundColor: Colors.white,
          ),
          const SizedBox(height: 15),
          const Text(
            'محمد باسيود',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
          const Text(
            'مطور برمجيات',
            style: TextStyle(
              fontSize: 18,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 20),
          _buildContactRow(Icons.email, 'mohammed.mb25@gmail.com'),
          _buildContactRow(Icons.phone, '775774322'),
          _buildContactRow(Icons.location_on, 'اليمن'),
        ],
      ),
    );
  }

  Widget _buildContactRow(IconData icon, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white70, size: 20),
          const SizedBox(width: 10),
          Text(text, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _buildSection({required String title, required Widget child}) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.2),
            spreadRadius: 2,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 121, 85, 72),
            ),
          ),
          const SizedBox(height: 10),
          child,
        ],
      ),
    );
  }

  Widget _buildAboutMe() {
    return const Text(
      'أنا مطور برمجيات شغوف بخبرة تمتد لعدة سنوات في بناء تطبيقات الويب والجوال. أمتلك مهارات عالية في Flutter و Dart وفهمًا عميقًا لمبادئ تطوير البرمجيات. أتعلم بسرعة وأعمل بروح الفريق، وأبحث دائمًا عن تحديات جديدة.',
      style: TextStyle(fontSize: 16, height: 1.5),
    );
  }
  
  Widget _buildPersonalInfo() {
    return const Column(
      children: [
        _InfoRow(label: 'تاريخ الميلاد:', value: '1 يناير 2002'),
        _InfoRow(label: 'العنوان:', value: 'سيئون - حي القرن'),
        _InfoRow(label: 'الحالة الاجتماعية:', value: 'أعزب'),
      ],
    );
  }

  Widget _buildSkills() {
    final skills = ['سباحة', 'كرة القدم', 'Git', 'Flutter', 'Dart'];
    return Wrap(
      spacing: 8.0,
      runSpacing: 4.0,
      children: skills.map((skill) {
        return Chip(
          label: Text(skill, style: const TextStyle(color: Colors.white)),
          backgroundColor: Colors.brown[600],
        );
      }).toList(),
    );
  }

  Widget _buildLanguages() {
    return const Column(
      children: [
        _LanguageItem(language: 'العربية', proficiency: 'اللغة الأم'),
        SizedBox(height: 8),
        _LanguageItem(language: 'الإنجليزية', proficiency: 'إتقان جيد'),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            value,
            style: const TextStyle(fontSize: 16),
          ),
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Color.fromARGB(255, 121, 85, 72),
            ),
          ),
        ],
      ),
    );
  }
}

class _LanguageItem extends StatelessWidget {
  final String language;
  final String proficiency;

  const _LanguageItem({required this.language, required this.proficiency});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          proficiency,
          style: const TextStyle(fontSize: 16),
        ),
        Text(
          language,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color.fromARGB(255, 121, 85, 72),
          ),
        ),
      ],
    );
  }
}
