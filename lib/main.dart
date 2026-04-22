import 'package:flutter/material.dart';
import 'package:flutter_application_1/game.dart';

class Tile extends StatelessWidget {
  const Tile(this.letter, this.hitType, {super.key});

  final String letter;
  final HitType hitType;

  @override
  Widget build(BuildContext context) {
    return Container(
      // color: switch (hitType) {
      //   HitType.none => Colors.grey,
      //   _=>Colors.green
      // },
      width: 60,
      height: 50,
    );
  }
}
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Align(
            key: const Key('appBarTitle'),
            alignment: Alignment.centerLeft,
            child: Text('Wordle'),
          ),
        ),
        body: Center(
          child: GamePage(),
        ),
      )
    );
  }
}
class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onSubmitGuess});

  final void Function(String) onSubmitGuess;

  @override
  Widget build(BuildContext context) {
    // You'll build the UI in the next steps.
    return Container(); // Placeholder
  }
}

class GamePage extends StatelessWidget {
  GamePage({super.key});
  final Game _game = Game();
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        spacing: 5.0,
        children: [
          for (final guess in _game.guesses)
            Row(
              spacing: 5.0,
              children: [
                for (final letter in guess) Tile(letter.char, letter.type),
              ],
            )
        ],
      ),
    );
  }
}
class GuessInput extends StatelessWidget {
  GuessInput({super.key, required this.onSubmitGuess});

  final void Function(String) onSubmitGuess;

  @override
  Widget build(BuildContext context) {
    // You'll build the UI in the next steps.
    return Container(); // Placeholder
  }
}

void main() {
  runApp(const MainApp());
}