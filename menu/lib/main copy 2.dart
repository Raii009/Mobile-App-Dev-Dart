import 'package:material_ui/material_ui.dart';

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
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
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
        title: Text(widget.title),
      ),
      body: Center(child: ListView(children: getdata(number))),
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
      const Text(
        'กดปุ่ม จำนวนกี่ครั้งแล้ว',
        style: TextStyle(
          fontSize: 30,
          color: Color.fromARGB(255, 26, 100, 165),
        ),
      ),
    );
    data.add(
      Text(
        '$number',
        style: TextStyle(
          fontSize: 40,
          color: Color.fromARGB(255, 26, 100, 165),
        ),
      ),
    );
    for (int i = 1; i <= countList; i++) {
      data.add(
        Text('ทดสอบ List with For รอบที่ $i'),
      ); // แสดงตามจำนวนครั้งที่กดปุ่ม
    }
    return data;
  }
}
