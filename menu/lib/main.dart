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
    foodmenu('ผัดกะเพราไก่', '69'),
    foodmenu('ผัดกะเพราเนื้อ', '89'),
    foodmenu('ผัดกะเพราทะเล', '99'),
    foodmenu('ก๋วยเตี๋ยวเนื้อน้ำตก', '79'),
    foodmenu('ก๋วยเตี๋ยวไก่ฉีก', '59'),
    foodmenu('ผัดไทยกุ้งสด', '89'),
    foodmenu('ซูชิแซลมอน', '49'),
    foodmenu('สลัดอกไก่ย่าง', '119'),
    foodmenu('ข้าวผัดกุ้ง', '79'),
    foodmenu('ข้าวผัดไก่', '69'),
    foodmenu('ต้มยำกุ้งน้ำข้น', '129'),
    foodmenu('แกงเขียวหวานไก่', '79'),
    foodmenu('ข้าวซอยไก่', '89'),
    foodmenu('ไก่ทอดหาดใหญ่', '75'),
    foodmenu('ปลาทอดกระเทียม', '99'),
    foodmenu('สุกี้น้ำทะเล', '89'),
    foodmenu('ผัดซีอิ๊วไก่', '69'),
    foodmenu('ราดหน้าทะเล', '89'),
    foodmenu('ยำวุ้นเส้นทะเล', '99'),
    foodmenu('ข้าวมันไก่ต้ม', '60'),
    foodmenu('สเต๊กปลาดอลลี่', '139'),
  ];

  @override
  Widget build(BuildContext context) {

    final totalPrice = menu.fold<int>(
      0,
      (sum, food) => sum + (int.tryParse(food.price) ?? 0),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Column(
        children: [
          Padding(padding: const EdgeInsets.all(12), // เพิ่ม padding รอบข้อความ
          child: Text
            ('ร้านนี้มี ${menu.length} เมนู, รวมราคาทุกเมนู เท่ากับ $totalPrice บาท', 
              style: const TextStyle(fontSize: 16),
            ),
          ),
          Expanded( // ใช้ Expanded เพื่อให้ ListView ขยายเต็มพื้นที่ที่เหลือ
            child: ListView.builder(
              itemCount: menu.length,
              itemBuilder: (BuildContext context, int index){
                foodmenu food = menu[index];
                return ListTile(
                  leading: const Icon(Icons.fastfood),
                  title: Text(
                    'เมนูที่ ${index + 1}',
                    style: const TextStyle(
                      fontSize: 16, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  subtitle: Text(
                    '${food.name} ราคา ${food.price} บาท',
                    style: const TextStyle(
                      fontSize: 14,
                      color: Color.fromARGB(255, 26, 100, 165),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      )
    );
  }
}