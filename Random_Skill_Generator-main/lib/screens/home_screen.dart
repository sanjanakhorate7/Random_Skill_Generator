import 'dart:math';
import 'package:flutter/material.dart';
import '../models/skill.dart';
import '../widgets/skill_card.dart';
import '../widgets/filter_section.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedDifficulty = "Easy";
  String selectedCategory = "Technical";
  List<Skill> generatedSkills = [];
  List<Skill> history = [];


  final List<Skill> skills = [
    Skill(
      title: "Build Calculator",
      description: "Create a simple calculator app using Flutter.",
      category: "Technical",
      difficulty: "Easy",
    ),
    Skill(
      title: "Write a Poem",
      description: "Write a poem about your day.",
      category: "Creative",
      difficulty: "Easy",
    ),
    Skill(
      title: "Meditation",
      description: "Practice mindful breathing for 10 minutes.",
      category: "Life",
      difficulty: "Easy",
    ),
  ];

  Widget neonGenerateButton() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.tealAccent.withOpacity(0.6),
            blurRadius: 20,
          ),
        ],
      ),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.tealAccent,
          foregroundColor: Colors.black,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        ),
        onPressed: generateSkill,
        icon: const Icon(Icons.bolt),
        label: const Text("Generate Skill"),
      ),
    );
  }

  void generateSkill() {
    final filtered = skills.where((skill) =>
    skill.category == selectedCategory &&
        skill.difficulty == selectedDifficulty).toList();

    filtered.shuffle();

    setState(() {
      generatedSkills = filtered.take(5).toList();
    });
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0F14),
        elevation: 0,
        title: Row(
          children: [
            const Icon(Icons.auto_awesome, color: Colors.tealAccent),
            const SizedBox(width: 10),
            const Text(
              "Random Skill Generator",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
      body: Container(
    decoration: const BoxDecoration(
    gradient: LinearGradient(
    colors: [
    Color(0xFF0B0F14),
    Color(0xFF111827),
    ],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    ),
    ),
    child: Center(
    child: Column(
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
    FilterSection(
    selectedCategory: selectedCategory,
    selectedDifficulty: selectedDifficulty,
    onCategoryChanged: (val) {
    setState(() => selectedCategory = val);
    },
    onDifficultyChanged: (val) {
    setState(() => selectedDifficulty = val);
    },
    ),

    const SizedBox(height: 20),

    neonGenerateButton(),

    const SizedBox(height: 20),

      if (generatedSkills.isNotEmpty)
        Expanded(
          child: ListView.builder(
            itemCount: generatedSkills.length,
            itemBuilder: (context, index) {
              return SkillCard(skill: generatedSkills[index]);
            },
          ),
        )
      ,
    ],
    ),
    ),
    ),
    );

  }
}
