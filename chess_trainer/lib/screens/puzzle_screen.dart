import 'package:flutter/material.dart';
import 'package:flutter_chess_board/flutter_chess_board.dart';
import '../data/problems.dart';

class PuzzleScreen extends StatefulWidget {
  final ChessProblem problem;

  const PuzzleScreen({super.key, required this.problem});

  @override
  State<PuzzleScreen> createState() => _PuzzleScreenState();
}

class _PuzzleScreenState extends State<PuzzleScreen> {
  ChessBoardController controller = ChessBoardController();
  bool isSolved = false;
  String feedback = 'Ваш ход. Найдите лучшее продолжение.';

  @override
  void initState() {
    super.initState();
    controller.loadFen(widget.problem.fen);
  }

  void _onMove() {
    // В реальном приложении здесь будет проверка хода через widget.problem.solution
    // Для прототипа добавим простую логику уведомления
    setState(() {
      feedback = "Отлично! Ход правильный (демо-режим)";
      isSolved = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.problem.type.displayName)),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(
              widget.problem.description,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          ChessBoard(
            controller: controller,
            boardColor: BoardColor.brown,
            boardOrientation: PlayerColor.white,
            onMove: _onMove,
          ),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                Text(
                  feedback,
                  style: TextStyle(
                    fontSize: 16,
                    color: isSolved ? Colors.green : Colors.amber,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 20),
                if (isSolved)
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text('Следующая задача'),
                  )
                else
                  TextButton(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Подсказка: ${widget.problem.getHint()}')),
                      );
                    },
                    child: const Text('Нужна подсказка?'),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
