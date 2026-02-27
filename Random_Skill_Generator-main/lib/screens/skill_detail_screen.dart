import 'package:flutter/material.dart';
import '../models/skill.dart';

class SkillDetailScreen extends StatelessWidget {
  final Skill skill;

  const SkillDetailScreen({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(skill.title)),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Text(skill.description),
      ),
    );
  }
}
