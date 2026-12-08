import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const new({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String getResult(int com, int user) {
    if (com == user) {
      return "무승부!";
    }
    if (user == 1) {
      // 가위일때
      if (com == 2) {
        return "COM 승!";
      } else {
        return "USER 승!";
      }
    } else if (user == 2) {
      // 바위 일때
      if (com == 1) {
        return "USER 승!";
      } else {
        return "COM 승!";
      }
    } else if (user == 3) {
      // 보 일때
      if (com == 1) {
        return "COM 승!";
      } else {
        return "USER 승!";
      }
    }
    return "알수 없는 오류 입니다.";
  }

  List<String> selections = [
    'images/question.webp',
    'images/scissors.png',
    'images/rock.png',
    'images/paper.png',
  ];

  // 가위 : 1, 바위 : 2, 보 : 3
  int comIndex = 0;
  int userIndex = 0;
  String result = "버튼을 눌러주세요.";

  int gameCount = 0;
  int userWinCount = 0;
  int comWinCount = 0;
  double winRate = 0.0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '가위바위보 게임',
      home: Scaffold(
        appBar: AppBar(
          title: Text('가위바위보 게임'),
          centerTitle: true, // 제목 가운데
        ),
        body:
            // 화면 전체 Column
            Column(
              children: [
                // com , user row
                Row(
                  children: [
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'COM',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: BoxBorder.all(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                          child: Image.asset(
                            selections[comIndex],
                            width: 150,
                            height: 150,
                          ),
                        ),
                      ],
                    ),
                    Spacer(),
                    Padding(
                      padding: EdgeInsets.only(top: 20),
                      child: Text(
                        'VS',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                    ),
                    Spacer(),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'USER',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: BoxBorder.all(
                              color: Colors.black,
                              width: 2,
                            ),
                          ),
                          child: Image.asset(
                            selections[userIndex],
                            width: 150,
                            height: 150,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 60),
                // 결과창
                Container(
                  width: double.infinity,
                  height: 100,
                  color: Colors.blue,
                  alignment: Alignment.center,
                  child: Text(
                    result,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.yellowAccent,
                    ),
                  ),
                ),
                SizedBox(height: 60),
                //전적 창
                Column(
                  children: [
                    Text(
                      '전적',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Container(
                      width: double.infinity,
                      height: 100,
                      color: Colors.lightGreen,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '총 횟수 : $gameCount',
                                style: TextStyle(fontSize: 20),
                              ),
                              SizedBox(width: 30),
                              Text(
                                'USER 승 : $userWinCount',
                                style: TextStyle(fontSize: 20),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'COM 승 : $comWinCount',
                                style: TextStyle(fontSize: 20),
                              ),
                              SizedBox(width: 30),
                              Text(
                                '승률 : ${winRate.toStringAsFixed(3)}%',
                                style: TextStyle(fontSize: 20),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
        floatingActionButton: Row(
          children: [
            SizedBox(width: 32),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  comIndex = Random().nextInt(3) + 1;
                  userIndex = 1;
                  result = getResult(comIndex, userIndex);
                  gameCount++; // 게임 수 증가
                  if (result.startsWith("USER")) {
                    // USER 승! 일 경우
                    userWinCount++;
                  } else if (result.startsWith("COM")) {
                    // COM 승! 일 경우
                    comWinCount++;
                  }
                  winRate = userWinCount / gameCount * 100;
                });
              },
              child: Text('가위', style: TextStyle(fontSize: 20)),
            ),
            Spacer(),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  comIndex = Random().nextInt(3) + 1;
                  userIndex = 2;
                  result = getResult(comIndex, userIndex);
                  gameCount++; // 게임 수 증가
                  if (result.startsWith("USER")) {
                    // USER 승! 일 경우
                    userWinCount++;
                  } else if (result.startsWith("COM")) {
                    // COM 승! 일 경우
                    comWinCount++;
                  }
                  winRate = userWinCount / gameCount * 100;
                });
              },
              child: Text('바위', style: TextStyle(fontSize: 20)),
            ),
            Spacer(),
            FloatingActionButton(
              onPressed: () {
                setState(() {
                  comIndex = Random().nextInt(3) + 1;
                  userIndex = 3;
                  result = getResult(comIndex, userIndex);
                  gameCount++; // 게임 수 증가
                  if (result.startsWith("USER")) {
                    // USER 승! 일 경우
                    userWinCount++;
                  } else if (result.startsWith("COM")) {
                    // COM 승! 일 경우
                    comWinCount++;
                  }
                  winRate = userWinCount / gameCount * 100;
                });
              },
              child: Text('보', style: TextStyle(fontSize: 20)),
            ),
          ], // 가위 바위 보 버튼
        ),
      ),
    );
  }
}
