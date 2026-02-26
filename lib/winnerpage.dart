import 'package:flutter/material.dart';

class winnerPage extends StatelessWidget {
  int score = 0;
  String player = "";
  // Color screencolour;

  winnerPage(this.score, this.player, {super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: player == "A" ? Colors.red : Colors.blue,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              score.toString(),
              style: TextStyle(fontSize: 60, fontWeight: FontWeight.bold),
            ),
            Text(
              player == "A" ? "Player A Won" : "Player B Won",
              style: TextStyle(fontSize: 30),
            ),
            MaterialButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              color: Colors.white,
              child: Text("Restart game"),
            ),
          ],
        ),
      ),
    );
  }
}
