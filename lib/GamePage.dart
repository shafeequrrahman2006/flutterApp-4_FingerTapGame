import 'package:flutter/material.dart';
import 'package:fingertap_game/winnerpage.dart';


class Gamepage extends StatefulWidget {
  const Gamepage({super.key});

  @override
  State<Gamepage> createState() => _GamepageState();
}

class _GamepageState extends State<Gamepage> {
  double blueCard = 0;
  double redCard = 0;
  int playerAscore = 0;
  int playerBscore = 0;
  bool init = false;
  
  @override
  Widget build(BuildContext context) {
    if (init == false) {
      blueCard = MediaQuery.of(context).size.height / 2;
      redCard = MediaQuery.of(context).size.height / 2;
      init = true;
    }
    return Scaffold(
      body: Column(
        children: [
          //blue player
          MaterialButton(
            onPressed: () {
              setState(() {
                blueCard += 30;
                redCard -= 30;
                playerBscore += 5;
              });
              double MaxHeight = MediaQuery.of(context).size.height - 60;
              if (blueCard > MaxHeight) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => winnerPage(playerBscore, "B"),
                  ),
                );
              }
            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: blueCard,
              color: Colors.blueAccent,
              alignment: Alignment.topLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player B",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerBscore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
          //red player
          MaterialButton(
            onPressed: () {
              setState(() {
                setState(() {
                  redCard += 30;
                  blueCard -= 30;
                  playerAscore += 5;
                });
                // double screenHeight = MediaQuery.of(context).size.height;
                double MaxHeight = MediaQuery.of(context).size.height - 60;
                if (redCard > MaxHeight) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => winnerPage(playerAscore, "A"),
                    ),
                  );
                }
              });
            },
            padding: EdgeInsets.zero,
            child: Container(
              width: double.infinity,
              height: redCard,
              color: Colors.red,
              alignment: Alignment.bottomLeft,
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      "Player A",
                      style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Text(
                    playerAscore.toString(),
                    style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}