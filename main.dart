import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyWebsite());
}

class MyWebsite extends StatelessWidget {
  const MyWebsite({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'My Portfolio',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            return const MobileHomePage();
          } else {
            return const DesktopHomePage();
          }
        },
      ),
    );
  }
}

// ============ DESKTOP VERSION ============
class DesktopHomePage extends StatefulWidget {
  const DesktopHomePage({super.key});

  @override
  State<DesktopHomePage> createState() => _DesktopHomePageState();
}

class _DesktopHomePageState extends State<DesktopHomePage> {
  final ScrollController _scrollController = ScrollController();
  int _selectedIndex = 0;

  final List<String> _sectionKeys = ['home', 'about', 'projects', 'contact'];

  void _scrollToSection(int index) {
    setState(() => _selectedIndex = index);
    _scrollController.animateTo(
      index * MediaQuery.of(context).size.height * 0.8,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _scrollToSection,
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.home),
                label: Text('Home'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person),
                label: Text('About'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.code),
                label: Text('Projects'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.email),
                label: Text('Contact'),
              ),
            ],
          ),
          Expanded(
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                children: const [
                  HomeSection(),
                  AboutSection(),
                  ProjectsSection(),
                  ContactSection(),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ============ MOBILE VERSION ============
class MobileHomePage extends StatelessWidget {
  const MobileHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Portfolio'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: const SingleChildScrollView(
        child: Column(
          children: [
            HomeSection(),
            AboutSection(),
            ProjectsSection(),
            ContactSection(),
          ],
        ),
      ),
    );
  }
}

// ============ HOME SECTION ============
class HomeSection extends StatelessWidget {
  const HomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Colors.blue.shade50, Colors.white],
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: Colors.blue, width: 4),
            ),
            child: const Icon(
              Icons.person,
              size: 80,
              color: Colors.blue,
            ),
          ).animate().fadeIn().scale(),
          const SizedBox(height: 30),
          const Text(
            'Halo, Saya',
            style: TextStyle(fontSize: 24, color: Colors.grey),
          ).animate().fadeIn(delay: 300.ms),
          const Text(
            'Flutter Developer',
            style: TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.bold,
              color: Colors.blue,
            ),
          ).animate().fadeIn(delay: 500.ms),
          const SizedBox(height: 20),
          const Text(
            'Saya membuat aplikasi mobile & web dengan Flutter',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ).animate().fadeIn(delay: 700.ms),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.download),
            label: const Text('Download CV'),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
              backgroundColor: Colors.blue,
              foregroundColor: Colors.white,
            ),
          ).animate().fadeIn(delay: 900.ms),
        ],
      ),
    );
  }
}

// ============ ABOUT SECTION ============
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        children: [
          const Text(
            'Tentang Saya',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          const Text(
            'Saya adalah developer Flutter dengan pengalaman 2 tahun.',
            style: TextStyle(fontSize: 18, color: Colors.grey),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _buildSkillChip('Flutter', Icons.code),
              _buildSkillChip('Dart', Icons.computer),
              _buildSkillChip('Firebase', Icons.fireplace),
              _buildSkillChip('REST API', Icons.api),
              _buildSkillChip('UI/UX', Icons.design_services),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String label, IconData icon) {
    return Chip(
      avatar: Icon(icon, size: 18, color: Colors.blue),
      label: Text(label),
      backgroundColor: Colors.blue.shade50,
      side: BorderSide.none,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
    );
  }
}

// ============ PROJECTS SECTION ============
class ProjectsSection extends StatelessWidget {
  const ProjectsSection({super.key});

  final List<Map<String, String>> projects = const [
    {
      'title': 'Aplikasi To-Do',
      'desc': 'Manajemen tugas dengan Firebase',
      'icon': 'checklist',
    },
    {
      'title': 'E-Commerce App',
      'desc': 'Aplikasi belanja online',
      'icon': 'shopping_cart',
    },
    {
      'title': 'Portfolio Website',
      'desc': 'Website portfolio ini',
      'icon': 'web',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      color: Colors.grey.shade50,
      child: Column(
        children: [
          const Text(
            'Proyek Saya',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 30,
            runSpacing: 30,
            alignment: WrapAlignment.center,
            children: projects.map((project) {
              return Card(
                elevation: 4,
                child: SizedBox(
                  width: 300,
                  child: Column(
                    children: [
                      Container(
                        height: 150,
                        color: Colors.blue.shade100,
                        child: Icon(
                          _getIcon(project['icon']!),
                          size: 60,
                          color: Colors.blue,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Text(
                              project['title']!,
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(project['desc']!),
                            const SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {},
                              child: const Text('Lihat Detail'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  IconData _getIcon(String name) {
    switch (name) {
      case 'checklist':
        return Icons.checklist;
      case 'shopping_cart':
        return Icons.shopping_cart;
      case 'web':
        return Icons.web;
      default:
        return Icons.code;
    }
  }
}

// ============ CONTACT SECTION ============
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 80),
      child: Column(
        children: [
          const Text(
            'Hubungi Saya',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 40),
          Wrap(
            spacing: 20,
            runSpacing: 20,
            alignment: WrapAlignment.center,
            children: [
              _buildContactCard(
                Icons.email,
                'Email',
                'email@example.com',
                'mailto:email@example.com',
              ),
              _buildContactCard(
                Icons.phone,
                'Telepon',
                '+62 812-3456-7890',
                'tel:+6281234567890',
              ),
              _buildContactCard(
                Icons.link,
                'LinkedIn',
                'linkedin.com/in/username',
                'https://linkedin.com',
              ),
              _buildContactCard(
                Icons.code,
                'GitHub',
                'github.com/username',
                'https://github.com',
              ),
            ],
          ),
          const SizedBox(height: 60),
          const Text(
            '© 2024 My Portfolio. All rights reserved.',
            style: TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget _buildContactCard(IconData icon, String label, String value, String url) {
    return Card(
      elevation: 2,
      child: InkWell(
        onTap: () async {
          if (await canLaunchUrl(Uri.parse(url))) {
            await launchUrl(Uri.parse(url));
          }
        },
        child: Container(
          width: 180,
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Icon(icon, size: 40, color: Colors.blue),
              const SizedBox(height: 12),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                value,
                style: const TextStyle(fontSize: 12, color: Colors.grey),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}