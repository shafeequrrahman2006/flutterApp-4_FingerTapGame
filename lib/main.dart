import 'package:flutter/material.dart';
import 'package:fingertap_game/GamePage.dart';

void main() {
  runApp(MaterialApp(home: Mainpage()));
}

class Mainpage extends StatelessWidget {
  const Mainpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(   
      body: Column(
        children: [
          Container(
            color: Colors.blueAccent,
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 2,
            child: Center(
              child: MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Gamepage()),
                  );
                },
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                color: Colors.white,
                child: Text("START"),
              ),
            ),
          ),
          Container(
            color: Colors.red,
            width: double.infinity,
            height: MediaQuery.of(context).size.height / 2,
            child: Center(
              child: MaterialButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => Gamepage()),
                  );
                },
                shape: CircleBorder(),
                height: 150,
                minWidth: 150,
                color: Colors.white,
                child: Text("START"),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
