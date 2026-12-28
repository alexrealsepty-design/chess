/// Difficulty levels for Bots
enum BotDifficulty {
  beginner, // ~600-1000 Elo
  intermediate, // ~1000-1400 Elo
  advanced, // ~1400-1800 Elo
  master, // ~1800-2200 Elo
  grandmaster; // 2200+ Elo

  String get displayName {
    switch (this) {
      case BotDifficulty.beginner: return 'Новичок';
      case BotDifficulty.intermediate: return 'Любитель';
      case BotDifficulty.advanced: return 'Опытный';
      case BotDifficulty.master: return 'Мастер';
      case BotDifficulty.grandmaster: return 'Гроссмейстер';
    }
  }
}

/// Represents a Chess Bot with specific Elo and playstyle
class ChessBot {
  final String id;
  final String name;
  final BotDifficulty difficulty;
  final int elo;
  final String avatarPath;
  final String description;

  // Specific Engine parameters for Stockfish or custom logic
  final int skillLevel; // 0 to 20 for Stockfish
  final int searchDepth; // Depth of calculation
  final int errorRate; // Probability of making a mistake (0-100)

  const ChessBot({
    required this.id,
    required this.name,
    required this.difficulty,
    required this.elo,
    required this.avatarPath,
    required this.description,
    this.skillLevel = 0,
    this.searchDepth = 1,
    this.errorRate = 50,
  });
}

/// Library of available bots
class BotLibrary {
  static const List<ChessBot> availableBots = [
    ChessBot(
      id: 'bot_pawn',
      name: 'Пешка Петр',
      difficulty: BotDifficulty.beginner,
      elo: 600,
      avatarPath: 'assets/bots/pawn.png',
      description: 'Часто зевает фигуры. Идеально для тех, кто только начал.',
      skillLevel: 0,
      searchDepth: 1,
      errorRate: 60,
    ),
    ChessBot(
      id: 'bot_knight',
      name: 'Конь Константин',
      difficulty: BotDifficulty.intermediate,
      elo: 1200,
      avatarPath: 'assets/bots/knight.png',
      description: 'Играет надежно, но боится сложных комбинаций.',
      skillLevel: 5,
      searchDepth: 4,
      errorRate: 30,
    ),
    ChessBot(
      id: 'bot_rook',
      name: 'Ладья Леонид',
      difficulty: BotDifficulty.advanced,
      elo: 1700,
      avatarPath: 'assets/bots/rook.png',
      description: 'Серьезный противник. Хорошо видит тактику.',
      skillLevel: 12,
      searchDepth: 8,
      errorRate: 15,
    ),
    ChessBot(
      id: 'bot_queen',
      name: 'Королева Камилла',
      difficulty: BotDifficulty.master,
      elo: 2200,
      avatarPath: 'assets/bots/queen.png',
      description: 'Играет на уровне мастера FIDE. Практически не делает ошибок.',
      skillLevel: 18,
      searchDepth: 14,
      errorRate: 5,
    ),
    ChessBot(
      id: 'bot_king',
      name: 'Король Магнус (Бот)',
      difficulty: BotDifficulty.grandmaster,
      elo: 2800,
      avatarPath: 'assets/bots/king.png',
      description: 'Максимальная сложность. Удачи, она вам понадобится!',
      skillLevel: 20,
      searchDepth: 24,
      errorRate: 0,
    ),
  ];

  static ChessBot getByElo(int elo) {
    return availableBots.reduce((a, b) => (a.elo - elo).abs() < (b.elo - elo).abs() ? a : b);
  }
}
