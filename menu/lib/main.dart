import 'package:material_ui/material_ui.dart';

import 'foodmenu.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ListView',
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 204, 226, 233),
        ),
      ),
      home: const MyHomePage(title: '6806022510122--Menu'),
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
  List<foodmenu> menu = [
    foodmenu('ผัดกระเพรา', '69'),
    foodmenu('ก๋วยเตี๋ยว', '59'),
    foodmenu('ผัดไทย', '89'),
    foodmenu('ซูชิ', '49'),
    foodmenu('สลัด', '119'),
  ];

  // int number = 0;

  // void _incrementCounter() {
  //   setState(() {
  //     number++;
  //   });
  // }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Center(
        child: ListView.builder(
          itemCount: menu.length,
          itemBuilder: (BuildContext context, int index) {
            foodmenu food = menu[index];
            return ListTile(
              leading: Icon(Icons.add_shopping_cart),
              title: Text(
                'เมนูที่ ${index + 1}',
                style: TextStyle(fontWeight: FontWeight(500), fontSize: 20),
              ),
              subtitle: Text(
                food.name + ' ราคา ' + food.price + ' บาท',
                style: TextStyle(fontSize: 15, color: Colors.red),
              ),
            );
          },
        ),
      ),
    );
  }
}
