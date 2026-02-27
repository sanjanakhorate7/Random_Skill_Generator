import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../screens/skill_detail_screen.dart';



class SkillCard extends StatelessWidget {
  final Skill skill;


  const SkillCard({super.key, required this.skill});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
        onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => SkillDetailScreen(skill: skill),
        ),
      );
    },
    child: Container(

    margin: const EdgeInsets.only(top: 20),
      decoration: BoxDecoration(
        color: const Color(0xFF121821),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.25),
            blurRadius: 25,
            spreadRadius: 1,
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.code, color: Colors.pinkAccent, size: 40),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {},
              child: const Text("Mark Completed"),
            ),

            Text(
              skill.title,
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Practice this skill today",
              style: TextStyle(color: Colors.grey[400]),
            ),

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(label: Text(skill.category)),
                const SizedBox(width: 8),
                Chip(label: Text(skill.difficulty)),
              ],
            )
          ],
        ),
      ),
    ),
    );

  }
}
