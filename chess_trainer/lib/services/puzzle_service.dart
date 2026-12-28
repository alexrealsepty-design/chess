import 'dart:convert';
import '../data/problems.dart';
import '../models/bot.dart'; // assuming we might need it, but focusing on puzzles

class PuzzleService {
  // В будущем сюда можно добавить загрузку из Local Storage или API
  static List<ChessProblem> _allPuzzles = [];

  static Future<void> init() async {
    // Здесь будет код загрузки из JSON-файла
    // Для начала используем наши встроенные задачи
    _allPuzzles = ProblemLibrary.sampleProblems;
  }

  static List<ChessProblem> getPuzzles({
    required ProblemType type,
    required int minElo,
    required int maxElo,
  }) {
    return _allPuzzles.where((p) =>
      p.type == type &&
      p.eloRating >= minElo &&
      p.eloRating <= maxElo
    ).toList();
  }

  // Метод для импорта огромного количества задач
  static void importFromJson(String jsonString) {
    final List<dynamic> data = jsonDecode(jsonString);
    for (var item in data) {
      // Парсинг каждой задачи из внешнего источника (например Lichess)
      // _allPuzzles.add(ChessProblem(...));
    }
  }
}
