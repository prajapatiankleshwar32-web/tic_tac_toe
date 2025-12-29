import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:tic_tac_toe/colors.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  bool OTurn = true;
  List<String> displayXO = ['', '', '', '', '', '', '', '', ''];

  static var customFontWhite = GoogleFonts.coiny(
    textStyle: TextStyle(color: Colors.white, letterSpacing: 3, fontSize: 28),
  );

  bool checkWinner(int index) {
    if (!OTurn) {
      return chechWinnerPlayer('X');
    } else {
      return chechWinnerPlayer('O');
    }
  }

  bool chechWinnerPlayer(String player) {
    if (displayXO[0] == player &&
        displayXO[1] == player &&
        displayXO[2] == player) {
      return true;
    }
    if (displayXO[0] == player &&
        displayXO[3] == player &&
        displayXO[6] == player) {
      return true;
    }
    if (displayXO[6] == player &&
        displayXO[7] == player &&
        displayXO[8] == player) {
      return true;
    }
    if (displayXO[2] == player &&
        displayXO[5] == player &&
        displayXO[8] == player) {
      return true;
    }
    if (displayXO[1] == player &&
        displayXO[4] == player &&
        displayXO[7] == player) {
      return true;
    }
    if (displayXO[0] == player &&
        displayXO[4] == player &&
        displayXO[8] == player) {
      return true;
    }
    if (displayXO[2] == player &&
        displayXO[4] == player &&
        displayXO[6] == player) {
      return true;
    }
    if (displayXO[3] == player &&
        displayXO[4] == player &&
        displayXO[5] == player) {
      return true;
    }
    return false;
  }

  void showCustomDialog() {
    final String winner = OTurn ? 'O' : 'X';
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Winner  🎉'),
          content: Text('$winner is Winner  '),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                reset();
              },
              child: const Text('Restart'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: MainColor.primaryColor,
      body: Padding(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            Center(
              child: Text(
                'Tic Toc Toe',
                style: GoogleFonts.coiny(
                  textStyle: TextStyle(color: Colors.white, fontSize: 25),
                ),
              ),
            ),
            Expanded(
              child: GridView.builder(
                itemCount: displayXO.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  // mainAxisSpacing: 10,
                  // crossAxisSpacing: 10,
                  // childAspectRatio: 1.8,
                ),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      if (displayXO[index].isNotEmpty) {
                        return;
                      }
                      if (OTurn) {
                        displayXO[index] = 'O';
                      } else {
                        displayXO[index] = 'X';
                      }
                      setState(() {});
                      final winnerFound = checkWinner(index);
                      if (winnerFound) {
                        showCustomDialog();
                        // print('winner found ${OTurn ? 'O' : 'X'}');
                      } else {
                        OTurn = !OTurn;
                      }
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          width: 5,
                          color: MainColor.primaryColor,
                        ),
                        color: MainColor.secondaryColor,
                      ),
                      child: Center(
                        child: Text(
                          displayXO[index],
                          style: GoogleFonts.coiny(
                            textStyle: TextStyle(
                              fontSize: 64,
                              color: MainColor.primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                reset();
              },
              child: Text(
                'Reset',
                style: GoogleFonts.coiny(
                  textStyle: TextStyle(color: Colors.black, fontSize: 25),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void reset() {
    return setState(() {
      displayXO = ['', '', '', '', '', '', '', '', ''];
      OTurn = true;
    });
  }
}
