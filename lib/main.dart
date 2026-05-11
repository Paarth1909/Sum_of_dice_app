import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(const DiceApp());
}

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: DiceScreen(),
    );
  }
}

class DiceScreen extends StatefulWidget {
  const DiceScreen({super.key});

  @override
  State<DiceScreen> createState() => _DiceScreenState();
}

class _DiceScreenState extends State<DiceScreen> with TickerProviderStateMixin {
  int dice1 = 1;
  int dice2 = 1;

  late final AnimationController _controller = AnimationController(
    duration: const Duration(milliseconds: 600),
    vsync: this,
  );

  late final Animation<double> _animation = CurvedAnimation(
    parent: _controller, 
    curve: Curves.bounceOut,
    );

    @override
  void dispose() {
    // TODO: implement dispose
    _controller.dispose();
    super.dispose();
  }


  void rollDice() {
    setState(() {
      dice1 = Random().nextInt(6) + 1;
      dice2 = Random().nextInt(6) + 1;
    });
    _controller.reset();
    _controller.forward();


  }

  @override
  Widget build(BuildContext context) {
    int sum = dice1 + dice2;

    return Scaffold(
      appBar: AppBar(title: const Text("Dice App")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Dice 1: $dice1"),
            Text("Dice 2: $dice2"),
            const SizedBox(height: 20),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ScaleTransition(
                  scale: _animation,
                  child: Image.asset('assets/dice$dice1.png', width: 100)),
                const SizedBox(width: 10),
                ScaleTransition(
                  scale: _animation,
                  child: Image.asset('assets/dice$dice2.png', width: 100)),
              ],
            ),

            const SizedBox(height: 20),

            Text(
              "Sum: $sum",
              style: const TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: rollDice,
              child: const Text("Roll Dice"),
            ),
          ],
        ),
      ),
    );
  }
}