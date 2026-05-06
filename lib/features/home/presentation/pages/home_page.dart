import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../widgets/hero_section.dart';
import '../widgets/about_section.dart';
import '../widgets/skills_section.dart';
import '../widgets/projects_section.dart';
import '../widgets/graphic_design_section.dart';
import '../widgets/education_section.dart';
import '../widgets/contact_section.dart';
import '../widgets/footer_section.dart';
import '../widgets/navbar.dart';

class HomePage extends ConsumerStatefulWidget {
  const HomePage({super.key});

  @override
  ConsumerState<HomePage> createState() => _HomePageState();
}

class _HomePageState extends ConsumerState<HomePage> {
  final List<GlobalKey> _sectionKeys = List.generate(8, (index) => GlobalKey());
  final ScrollController _scrollController = ScrollController();
  final GlobalKey<NavbarState> _navbarKey = GlobalKey<NavbarState>();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_scrollController.hasClients) {
      _navbarKey.currentState?.updateScroll(_scrollController.offset > 50);
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Main Content
          SingleChildScrollView(
            controller: _scrollController,
            child: Column(
              children: [
                HeroSection(key: _sectionKeys[0]),
                AboutSection(key: _sectionKeys[1]),
                SkillsSection(key: _sectionKeys[2]),
                ProjectsSection(key: _sectionKeys[3]),
                GraphicDesignSection(key: _sectionKeys[4]),
                EducationSection(key: _sectionKeys[5]),
                ContactSection(key: _sectionKeys[6]),
                FooterSection(key: _sectionKeys[7]),
              ],
            ),
          ),

          // Navbar
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Navbar(key: _navbarKey, sectionKeys: _sectionKeys),
          ),
        ],
      ),
    );
  }
}
