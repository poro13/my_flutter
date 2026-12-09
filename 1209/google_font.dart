
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main(){
  runApp(Myapp());
}

class Myapp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        useMaterial3: true,
        //textTheme: GoogleFonts.hiMelodyTextTheme(),
        fontFamily: 'HiMelody-Regular',
      ),
      home: Scaffold(
        body: Center(
          child: Text(
            '구글 폰트 테스트.. Hello World',
          style: TextStyle(
            fontSize: 40,
            fontWeight: FontWeight.bold
          ),),
        ),
      ),
    );
  }
}