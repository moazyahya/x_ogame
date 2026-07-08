import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:x_ogame/game_page.dart';

class UserPage extends StatefulWidget {
  const UserPage({super.key});
  static const String routeName = 'UserPage';

  @override
  State<UserPage> createState() => _UserPageState();
}

String player1Choice = '';
String player2Choice = '';
bool chooseX = false;
bool chooseO = false;
TextEditingController player1Controller = TextEditingController();
TextEditingController player2Controller = TextEditingController();

class _UserPageState extends State<UserPage> {
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Stack(
          children: [
            Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage("assets/images/backGrond.png"),
                ),
                gradient: LinearGradient(
                  colors: [Color(0xff3A7BD5), Color(0xff00D2FF)],
                  begin: AlignmentGeometry.bottomCenter,
                  end: AlignmentGeometry.topCenter,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20.0,
                vertical: 14,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Tix-Tac-Toe',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 40,
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Name of the first player :  ',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: player1Controller,
                      cursorColor: Colors.black,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),

                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                        hintText: "Name",
                        hintStyle: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Choose X or O : ',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              chooseX = true;
                              chooseO = false;
                              player1Choice = "x";
                              player2Choice = 'o';
                            });
                          },
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: chooseX == true
                                  ? Colors.white.withValues(alpha: 0.3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/images/x_image.svg',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 50),
                        InkWell(
                          onTap: () {
                            setState(() {
                              chooseO = true;
                              chooseX = false;
                              player1Choice = "o";
                              player2Choice = 'x';
                            });
                          },
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: chooseO == true
                                  ? Colors.white.withValues(alpha: 0.3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/images/o_image.svg',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 40),
                    Text(
                      'Name of the second player :  ',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    TextField(
                      controller: player2Controller,
                      cursorColor: Colors.black,
                      style: TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 16,
                      ),

                      decoration: InputDecoration(
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                        hintText: "Name",
                        hintStyle: TextStyle(
                          color: Colors.black54,
                          fontWeight: FontWeight.w400,
                          fontSize: 16,
                        ),
                        filled: true,
                        fillColor: Colors.white,
                        border: OutlineInputBorder(
                          borderSide: BorderSide(color: Colors.transparent),
                          borderRadius: BorderRadius.circular(44),
                        ),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      'Choose X or O : ',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 24,
                      ),
                    ),
                    SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            setState(() {
                              chooseO = true;
                              chooseX = false;
                              player1Choice = "o";
                              player2Choice = 'x';
                            });
                          },
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: chooseO == true
                                  ? Colors.white.withValues(alpha: 0.3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/images/x_image.svg',
                              ),
                            ),
                          ),
                        ),
                        SizedBox(width: 50),
                        InkWell(
                          onTap: () {
                            setState(() {
                              chooseO = false;
                              chooseX = true;
                              player1Choice = "x";
                              player2Choice = 'o';
                            });
                          },
                          child: Container(
                            width: 130,
                            height: 130,
                            decoration: BoxDecoration(
                              color: chooseX == true
                                  ? Colors.white.withValues(alpha: 0.3)
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(32),
                            ),
                            child: Center(
                              child: SvgPicture.asset(
                                'assets/images/o_image.svg',
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                    Center(
                      child: SizedBox(
                        width: double.infinity,
                        height: 60,
                        child: TextButton(
                          onPressed: () {
                            if (player1Controller.text.trim().isEmpty ||
                                player2Controller.text.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.redAccent,
                                  content: Text(
                                    'The name is required',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              );
                              return;
                            }
                            if (player1Choice.trim().isEmpty ||
                                player2Choice.trim().isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  backgroundColor: Colors.redAccent,

                                  content: Text(
                                    "Please choose X or O",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              );
                              return;
                            }

                            Navigator.of(context).pushNamed(GamePage.routeName);
                          },
                          style: TextButton.styleFrom(
                            backgroundColor: Color(
                              0xff00D2FF,
                            ).withValues(alpha: 0.6),
                          ),
                          child: Text(
                            'Start Play',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
