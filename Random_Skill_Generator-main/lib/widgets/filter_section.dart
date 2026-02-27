import 'package:flutter/material.dart';

class FilterSection extends StatelessWidget {
  final String selectedDifficulty;
  final String selectedCategory;
  final Function(String) onDifficultyChanged;
  final Function(String) onCategoryChanged;

  const FilterSection({
    super.key,
    required this.selectedDifficulty,
    required this.selectedCategory,
    required this.onDifficultyChanged,
    required this.onCategoryChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        DropdownButton<String>(
          value: selectedDifficulty,
          items: ["Easy", "Medium", "Hard"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) => onDifficultyChanged(val!),
        ),
        const SizedBox(height: 10),
        DropdownButton<String>(
          value: selectedCategory,
          items: ["Technical", "Creative", "Life", "Fitness"]
              .map((e) => DropdownMenuItem(value: e, child: Text(e)))
              .toList(),
          onChanged: (val) => onCategoryChanged(val!),
        ),
      ],
    );
  }
}
