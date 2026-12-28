import 'package:flutter/material.dart';
import '../models/bot.dart';

class BotSelectionScreen extends StatelessWidget {
  const BotSelectionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final bots = BotLibrary.availableBots;

    return Scaffold(
      appBar: AppBar(title: const Text('Выберите противника')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: bots.length,
        itemBuilder: (context, index) {
          final bot = bots[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 16),
            child: ListTile(
              contentPadding: const EdgeInsets.all(16),
              leading: CircleAvatar(
                radius: 30,
                backgroundColor: _getDifficultyColor(bot.difficulty),
                child: const Icon(Icons.person, color: Colors.white, size: 30),
              ),
              title: Text(
                bot.name,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Эло: ${bot.elo} FIDE', style: const TextStyle(color: Colors.amber)),
                  const SizedBox(height: 4),
                  Text(bot.description),
                ],
              ),
              trailing: const Icon(Icons.play_arrow_rounded, size: 40, color: Colors.green),
              onTap: () {
                // Здесь будет запуск игры с Stockfish
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Запуск игры с ${bot.name}...')),
                );
              },
            ),
          );
        },
      ),
    );
  }

  Color _getDifficultyColor(BotDifficulty difficulty) {
    switch (difficulty) {
      case BotDifficulty.beginner: return Colors.green;
      case BotDifficulty.intermediate: return Colors.blue;
      case BotDifficulty.advanced: return Colors.orange;
      case BotDifficulty.master: return Colors.red;
      case BotDifficulty.grandmaster: return Colors.purple;
    }
  }
}
