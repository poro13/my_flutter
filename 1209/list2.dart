
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyList2Page(),
    );
  }
}

class MyList2Page extends StatefulWidget {
  const new({super.key});

  @override
  State<MyList2Page> createState() => _MyList2PageState();
}

class _MyList2PageState extends State<MyList2Page> {

  List<String> items = ['사과', '바나나', '포도', '오렌지'];

  TextEditingController controller = TextEditingController();

  void addFruit(){
    String fruit = controller.text.trim();
    if(fruit.isEmpty) return;

    // 중복검사(대소문자 구분없이)
    bool isDuplicate = items.any(
        (item) => item.toLowerCase() == fruit.toLowerCase()
    );

    if(isDuplicate){
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('이미 등록된 과일입니다.'),
          duration: Duration(seconds: 1),
        ),
      );
      return;
    }

    // for(String item in items){
    //   if(item == fruit){
    //     return;
    //   }
    // }

    setState(() {
      items.add(fruit);
      controller.clear();
    });
  }

  @override
  void dispose(){
    controller.dispose();
    super.dispose();
  }

  void addItem(){
    setState(() {
          items.add('새로운 과일');
        });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('과일목록'),
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(
                      hintText: '과일 이름 입력',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                SizedBox(width: 10,),
                ElevatedButton(
                  onPressed: addFruit,
                  child: Text('추가'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: items.length,
              itemBuilder: ((context,index) {
                return ListTile(
                  title: Text(items[index]),
                  trailing: IconButton(
                    icon: Icon(Icons.delete),
                    onPressed: (){
                      setState(() {
                        items.removeAt(index);
                      });
                    },
                  ),
                );
              }),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: addItem,
        child: Icon(Icons.add),
      ),
    );
  }
}