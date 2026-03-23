import 'package:flutter/material.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  var grid = ["-", "-", "-", "-", "-", "-", "-", "-", "-"];

  var winner = '';
  var currentPlayer = 'X';
  void playXO(i) {
    setState(() {
      if (grid[i] == '-') {
        grid[i] = currentPlayer;
        currentPlayer = currentPlayer == 'x' ? 'O' : 'x';
      }
    });
    findWinner(grid[i]);
  }

  bool checkMove(i1, i2, i3, sign) {
    if (grid[i1] == sign && grid[i2] == sign && grid[i3] == sign) {
      return true;
    }
    return false;
  }

  void findWinner(currentSign) {
    if (checkMove(0, 1, 2, currentSign) ||
        checkMove(3, 4, 5, currentSign) ||
        checkMove(6, 7, 8, currentSign) ||
        checkMove(0, 3, 6, currentSign) ||
        checkMove(1, 4, 7, currentSign) ||
        checkMove(2, 5, 8, currentSign) ||
        checkMove(0, 4, 8, currentSign) ||
        checkMove(2, 4, 6, currentSign)) {
      setState(() {
        winner = currentSign;
      });
    }
  }

  void resetGame() {
    setState(() {
      winner = "";
      grid = ["-", "-", "-", "-", "-", "-", "-", "-", "-"];
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          children: [
            if (winner != '')
              Text('$winner won the game', style: TextStyle(fontSize: 50)),
            Container(
              constraints: BoxConstraints(maxHeight: 300, maxWidth: 300),
              margin: EdgeInsets.all(5),
              color: Colors.black,
              child: GridView.builder(
                shrinkWrap: true,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                ),
                itemCount: grid.length,
                itemBuilder: (context, index) => Material(
                  color: Colors.deepOrange,
                  child: InkWell(
                    //splashColor: Colors.blueGrey,
                    onTap: () => playXO(index),
                    child: Center(
                      child: Text(grid[index], style: TextStyle(fontSize: 50)),
                    ),
                  ),
                ),
              ),
            ),

            ElevatedButton(onPressed: resetGame, child: Text('Play Again')),
          ],
        ),
      ),
    );
  }
}
