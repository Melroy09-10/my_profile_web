import 'package:flutter/material.dart';

class SkillsManagement extends StatelessWidget {
  const SkillsManagement({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Manage Skills")),
      body: const Center(child: Text("Skills Management Section")),
    );
  }
}
