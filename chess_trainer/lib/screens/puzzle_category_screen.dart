import 'package:flutter/material.dart';
import '../data/problems.dart';
import 'puzzle_screen.dart';

class PuzzleCategoryScreen extends StatelessWidget {
  const PuzzleCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Тренировка')),
      body: GridView.count(
        padding: const EdgeInsets.all(16),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        children: ProblemType.values.map((type) => _buildCategoryCard(context, type)).toList(),
      ),
    );
  }

  Widget _buildCategoryCard(BuildContext context, ProblemType type) {
    return InkWell(
      onTap: () {
        // Берем случайную задачу этого типа
        final problem = ProblemLibrary.getRandom(
          type: type,
          minElo: 800,
          maxElo: 3000,
        );
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PuzzleScreen(problem: problem)),
        );
      },
      child: Card(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_getIconForType(type), size: 48, color: Colors.amber),
            const SizedBox(height: 12),
            Text(
              type.displayName,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  IconData _getIconForType(ProblemType type) {
    switch (type) {
      case ProblemType.tactic: return Icons.flash_on;
      case ProblemType.mate: return Icons.check_circle_outline;
      case ProblemType.endgame: return Icons.hourglass_bottom;
      case ProblemType.opening: return Icons.book;
      case ProblemType.strategy: return Icons.psychology;
    }
  }
}
