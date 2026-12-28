/// Types of chess problems
enum ProblemType {
  tactic,
  mate,
  endgame,
  opening,
  strategy;

  String get displayName {
    switch (this) {
      case ProblemType.tactic:
        return 'Тактика';
      case ProblemType.mate:
        return 'Мат';
      case ProblemType.endgame:
        return 'Эндшпиль';
      case ProblemType.opening:
        return 'Дебют';
      case ProblemType.strategy:
        return 'Стратегия';
    }
  }
}

/// Difficulty levels based on Elo rating
class ProblemDifficulty {
  final int eloMin;
  final int eloMax;
  final String label;
  final String description;

  const ProblemDifficulty({
    required this.eloMin,
    required this.eloMax,
    required this.label,
    required this.description,
  });

  static const Map<int, ProblemDifficulty> byElo = {
    800: ProblemDifficulty(
      eloMin: 800,
      eloMax: 1199,
      label: 'Новичок (800-1199)',
      description: 'Очевидные ходы, простые тактики',
    ),
    1200: ProblemDifficulty(
      eloMin: 1200,
      eloMax: 1599,
      label: 'Клубный (1200-1599)',
      description: 'Комбинации на 2-3 хода',
    ),
    1600: ProblemDifficulty(
      eloMin: 1600,
      eloMax: 1999,
      label: 'Эксперт (1600-1999)',
      description: 'Глубокий расчёт, позиционные нюансы',
    ),
    2000: ProblemDifficulty(
      eloMin: 2000,
      eloMax: 9999,
      label: 'Мастер (2000+)',
      description: 'Сложные комбинации, точный эндшпиль',
    ),
  };

  static ProblemDifficulty forElo(int elo) {
    // Find the appropriate difficulty bucket
    final sortedKeys = byElo.keys.toList()..sort();
    for (final key in sortedKeys.reversed) {
      if (elo >= key) {
        return byElo[key]!;
      }
    }
    return byElo[800]!; // fallback
  }
}

/// Represents a single chess problem
class ChessProblem {
  final String id;
  final ProblemType type;
  final String fen; // Position in Forsyth-Edwards Notation
  final String solution; // Best move(s) in UCI notation
  final String hint; // Optional hint
  final int maxMoves; // Maximum moves to solve
  final ProblemDifficulty difficulty;
  final String description; // Human-readable description
  final int eloRating; // Estimated Elo required to solve

  ChessProblem({
    required this.id,
    required this.type,
    required this.fen,
    required this.solution,
    this.hint = '',
    this.maxMoves = 3,
    required this.difficulty,
    required this.description,
    required this.eloRating,
  });

  /// Get the best move for the current player to move
  String get bestMove {
    // Parse the first move from solution (assuming UCI format)
    if (solution.isEmpty) return '';
    return solution.split(' ').first;
  }

  /// Check if the given move solves the problem
  bool isCorrectMove(String move) {
    final solutionMoves = solution.split(' ');
    return solutionMoves.contains(move);
  }

  /// Generate a human-readable hint based on the problem type
  String getHint() {
    if (hint.isNotEmpty) return hint;
    switch (type) {
      case ProblemType.mate:
        return 'Ищите мат в указанное количество ходов';
      case ProblemType.tactic:
        return 'Найдите выгодный ход';
      case ProblemType.endgame:
        return 'Учтите оставшиеся фигуры и пешки';
      case ProblemType.opening:
        return 'Учитывайте теорию дебюта';
      case ProblemType.strategy:
        return 'Анализируйте позицию и план игры';
    }
  }
}

/// Predefined problems for the training app
class ProblemLibrary {
  // Sample problems in FEN notation
  static final List<ChessProblem> sampleProblems = [
    // Mate in 1 - Beginner
    ChessProblem(
      id: 'm1-1',
      type: ProblemType.mate,
      fen: 'r1bqkb1r/pppp1Qpp/2n2n2/4p3/4P3/5N2/PPPP1PPP/R1B1KB1R w KQkq - 0 4',
      solution: 'e5',
      difficulty: ProblemDifficulty.byElo[800]!,
      description: 'Мат за 1 ход',
      eloRating: 800,
    ),
    // Simple tactic - Beginner
    ChessProblem(
      id: 't1-1',
      type: ProblemType.tactic,
      fen: 'r1bqkb1r/pppp1Qpp/2n2n2/4p3/4P3/5N2/PPPP1PPP/R1B1KB1R w KQkq - 0 4',
      solution: 'e5',
      difficulty: ProblemDifficulty.byElo[800]!,
      description: 'Найдите выгодный ход',
      eloRating: 800,
    ),
    // Mate in 2 - Club level
    ChessProblem(
      id: 'm2-1',
      type: ProblemType.mate,
      fen: '8/2p5/3p4/KP5r/1R3pKp/8/4P2P/8 w - - 0 1',
      solution: 'e7e8=Q',
      difficulty: ProblemDifficulty.byElo[1200]!,
      description: 'Мат за 2 хода',
      eloRating: 1200,
    ),
    // Intermediate tactic - Club level
    ChessProblem(
      id: 't1-2',
      type: ProblemType.tactic,
      fen: 'r1bqkb1r/pppp1Qpp/2n2n2/4p3/4P3/5N2/PPPP1PPP/R1B1KB1R w KQkq - 0 4',
      solution: 'e5',
      difficulty: ProblemDifficulty.byElo[1200]!,
      description: 'Тактика: найдите рискованный ход',
      eloRating: 1200,
    ),
    // Endgame puzzle - Expert level
    ChessProblem(
      id: 'e1-1',
      type: ProblemType.endgame,
      fen: '8/K7/8/8/8/8/8 w - - 0 1',
      solution: 'Kf6',
      difficulty: ProblemDifficulty.byElo[1600]!,
      description: 'Простой пешечный эндшпиль',
      eloRating: 1600,
    ),
    // Opening problem - any level
    ChessProblem(
      id: 'o1-1',
      type: ProblemType.opening,
      fen: 'r1bqkb1r/pppp1Qpp/2n2n2/4p3/4P3/5N2/PPPP1PPP/R1B1KB1R w KQkq - 0 4',
      solution: 'e5',
      difficulty: ProblemDifficulty.byElo[1200]!,
      description: 'Какой лучший ход в этой позиции дебюта?',
      eloRating: 1200,
    ),
  ];

  /// Get problems filtered by type and difficulty range
  static List<ChessProblem> getByTypeAndDifficulty({
    required ProblemType type,
    required int minElo,
    required int maxElo,
  }) {
    return sampleProblems.where((problem) {
      return problem.type == type &&
          problem.eloRating >= minElo &&
          problem.eloRating <= maxElo;
    }).toList();
  }

  /// Get a random problem within specified parameters
  static ChessProblem getRandom({
    ProblemType type = ProblemType.tactic,
    required int minElo,
    required int maxElo,
  }) {
    final filtered = getByTypeAndDifficulty(
      type: type,
      minElo: minElo,
      maxElo: maxElo,
    );
    if (filtered.isEmpty) {
      // Fallback to beginner problems
      return sampleProblems.first;
    }
    final randomIndex = DateTime.now().millisecondPercent ~/ (100 ~/ filtered.length);
    return filtered[randomIndex];
  }
}