import 'package:flutter/material.dart';

import 'foodMenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 's6806022510238',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'menu 4'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<foodMenu> menu = [
    foodMenu("กุ้งเผ้า", "350"),
    foodMenu("กระเพราะไก่", "60"),
    foodMenu("กุ้งแก้วแช่น้ำปลา", "120"),
    foodMenu("ตี๋น้อย", "276"),
    foodMenu("Hotpotman", "499"),
    foodMenu("ตัวแตกชาบู", "259"),
    foodMenu("ข้าวซอยไก่ ", "60"),
    foodMenu("ข้าวมันไก่", "60"),
    foodMenu("แกงเขียวหวาน", "50"),
    foodMenu("ลาบหมู", "70"),
  ];

  int number = 0;

  void _incrementCounter() {
    setState(() {
      number++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text("เลือกเมนูอาหาร"),
      ),

      body: ListView.builder(
        itemCount: menu.length,
        itemBuilder: (BuildContext context, int index) {
          foodMenu food = menu[index];

          return ListTile(
            leading: Icon(Icons.mark_email_read_outlined),
            title: Text("เมนูที่ ${index + 1}",style: TextStyle(fontSize: 30,color: Colors.blue),),
            subtitle: Text(food.name + "ราคา " + food.price + "บาท",
            style: TextStyle(fontSize: 30,color: Colors.red),
            ),
          );
        },
      ),
      // mainAxisAlignment: MainAxisAlignment.center,
      //     children: getdata(number),
      //   ),
      // ),

      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }

  List<Widget> getdata(int countList) {
    List<Widget> data = [];

    data.add(
      Text(
        "กดปุ่มเพิ่มค่า เพื่อเพิ่มตัวเลข",
        style: TextStyle(fontSize: 40, color: Colors.redAccent),
      ),
    );

    data.add(Text(number.toString(), style: TextStyle(fontSize: 60)));
    // data.add(Text("เพิ่มข้อมูล 1 "));
    // data.add(Text("เพิ่มข้อมูล 2"));
    for (int i = 1; i <= countList; i++) {
      var menu = ListTile(
        title: Text(
          "เมนูที่ $i",
          style: TextStyle(fontSize: 20, color: Colors.red),
        ),
        subtitle: Text(
          "รายระเอียดเมนทูที่ $i ",
          style: TextStyle(fontSize: 20, color: Colors.blue),
        ),
      );
      data.add(menu);
      // data.add(
      //   Text(
      //     "เพิ่มข้อมูล จาก  + $i",
      //     style: TextStyle(fontSize: 20, color: Colors.red),
      //   ),
      // );
    }
    return data;
  }
}
