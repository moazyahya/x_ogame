import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:x_ogame/user_page.dart';
import 'package:x_ogame/widgets/gameCard.dart';

class GamePage extends StatefulWidget {
  const GamePage({super.key});
  static const String routeName = 'gamePage';

  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  List<String?> values = List.filled(9, null);
  String currentPlayerChoise = player1Choice;
  String currentPlayerName = player1Controller.text;

  String? winner;
  void handelTap(int index) {
    if (values[index] != null || winner != null) return;

    setState(() {
      values[index] = currentPlayerChoise;

      if (checkWinner(currentPlayerChoise)) {
        winner = currentPlayerChoise;
        showEndDialog('$currentPlayerName is winner', true);
      } else if (!values.contains(null)) {
        showEndDialog('No one win', false);
      } else {
        currentPlayerChoise = (currentPlayerChoise == 'x' ? 'o' : 'x');

        currentPlayerName = (currentPlayerName == player1Controller.text
            ? player2Controller.text
            : player1Controller.text);
      }
    });
  }

  void showEndDialog(String message, bool iswinner) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          content: iswinner
              ? Lottie.asset('assets/animations/Trophy.json')
              : null,
          backgroundColor: Color(0xff00D2FF),
          title: Center(child: Text(message)),
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 30,
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),

              onPressed: () {
                Navigator.pop(context);
                setState(() {
                  values = List.filled(9, null);
                  currentPlayerChoise = player1Choice;
                  winner = null;
                });
              },
              child: Text('Play again'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pushNamed(UserPage.routeName);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                textStyle: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 16,
                ),
              ),
              child: Text('Exit'),
            ),
          ],
        );
      },
    );
  }

  bool checkWinner(String player) {
    List<List<int>> winPatterns = [
      [0, 1, 2],
      [3, 4, 5],
      [6, 7, 8],
      [0, 3, 6],
      [1, 4, 7],
      [2, 5, 8],
      [0, 4, 8],
      [2, 4, 6],
    ];

    for (var patterns in winPatterns) {
      if (values[patterns[0]] == player &&
          values[patterns[1]] == player &&
          values[patterns[2]] == player) {
        return true;
      }
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    // final args = ModalRoute.of(context)!.settings.arguments as List<dynamic>;

    return SafeArea(
      child: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xff3A7BD5), Color(0xff00D2FF)],
              begin: AlignmentGeometry.bottomCenter,
              end: AlignmentGeometry.topCenter,
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20),
            child: Column(
              children: [
                Expanded(
                  flex: 2,
                  child: Column(
                    children: [
                      // Container(
                      //   width: double.infinity,
                      //   height: 76,
                      //   decoration: BoxDecoration(
                      //     color: Colors.white,
                      //     borderRadius: BorderRadius.circular(44),
                      //   ),
                      //   child: Center(
                      //     child: Text(
                      //       '00:05',
                      //       style: TextStyle(
                      //         color: Colors.black,
                      //         fontWeight: FontWeight.w600,
                      //         fontSize: 30,
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      Expanded(
                        flex: 1,
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 20.0),
                          child: Text(
                            'it\'s ${currentPlayerName} turn',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 36,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                Expanded(
                  flex: 10,
                  child: LayoutBuilder(
                    builder: (context, BoxConstraints constraints) {
                      double height = constraints.maxHeight;

                      return ClipRRect(
                        borderRadius: BorderRadius.circular(44),
                        child: Container(
                          color: Colors.black,

                          child: GridView.builder(
                            physics: NeverScrollableScrollPhysics(),
                            itemCount: 9,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisSpacing: 1,
                                  mainAxisSpacing: 1,
                                  crossAxisCount: 3,
                                  mainAxisExtent: height / 3,
                                ),
                            itemBuilder: (context, index) {
                              return Gamecard(
                                onTap: () {
                                  handelTap(index);
                                },
                                value: values[index],
                              );
                            },
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
    ;
  }
}
