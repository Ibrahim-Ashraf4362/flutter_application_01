import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRoller();
  }
}

class _DiceRoller extends State<DiceRoller> {
  int currentDiceRoll = 1;

  void rollDice() {
    int counter = 0;

    Timer.periodic(const Duration(milliseconds: 100), (timer) {
      setState(() {
        currentDiceRoll = randomizer.nextInt(6) + 1;
      });

      counter++;

      if (counter == 20) {
        timer.cancel();
      }
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/dice-$currentDiceRoll.png",
          width: 200,
        ),

        const SizedBox(height: 20),

        TextButton(
          onPressed: rollDice,

          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: const TextStyle(fontSize: 42),
          ),

          child: const Text("Roll Dice"),
        ),
      ],
    );
  }
}