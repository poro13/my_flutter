
import 'package:material_ui/material_ui.dart';
import 'package:flutter/cupertino.dart';

void main(){
  runApp(MaterialApp(
    home: InputPage(),
  ));
}

class InputPage extends StatefulWidget {
  const new({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  bool isEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('switch 연습'),),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            SwitchListTile(
              title: Text('알림 받기'),
              value: isEnabled,
              onChanged: (value){
                setState(() {
                  isEnabled = value;
                });
              },
            ),
            SizedBox(height: 20,),
            FilledButton(
              onPressed: (){
                Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => ResultPage(enabled: isEnabled))
                );
              },
              child: Text('전달하기'),
            ),
          ],
        ),
      ),
    );
  }
}

class ResultPage extends StatelessWidget {
  final bool enabled;
  const new({super.key, required this.enabled});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('결과 페이지'),),
      body: Center(
        child: Text(
          enabled ? '알림 사용중' : '알림 사용안함',
        ),
      ),
    );
  }
}