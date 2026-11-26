import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(home: AboutMePage())); // เรียก AboutMePage เป็นหน้าหลัก
}

// เปลี่ยนจาก StatelessWidget (MyApp) เป็น StatefulWidget (AboutMePage) เพื่อรองรับการเปลี่ยนค่าจำนวน Like
class AboutMePage extends StatefulWidget {
  const AboutMePage({super.key}); // [แก้] ชื่อ constructor ให้ตรงกับชื่อคลาส AboutMePage

  @override
  State<AboutMePage> createState() => _AboutMePageState(); // [แก้] ให้ State ตรงกับ AboutMePage
}

class _AboutMePageState extends State<AboutMePage> {
  int _likes = 0; // เปลี่ยนชื่อตัวแปรจาก _counter เป็น _likes เพื่อเก็บจำนวนครั้งที่กด Like

  // เปลี่ยนจาก _incrementCounter เป็น _like() และเรียก setState เพื่อเพิ่มค่า _likes ทีละ 1 พร้อมอัปเดตหน้าจอ
  void _like() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _likes++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: const Text('Lab L1 · 67103556'), // [แก้] แสดงรหัส นศ. บน AppBar ตามโจทย์ Lab L1
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisSize: MainAxisSize.min, // ปรับเนื้อหากลางหน้าจอจาก counter เดิมเป็นหน้า About me ที่แสดงไอคอน ชื่อจริง รหัส นศ. จำนวน Likes และปุ่ม Like
          children: [
            const Icon(Icons.person, size: 96), // เพิ่มไอคอนโปรไฟล์ขนาด 96
            const SizedBox(height: 12),
            const Text('ณัฐณิชา ดวงสกุล · 67103556'), // แสดงชื่อจริงและรหัสนักศึกษา
            const SizedBox(height: 12),
            // แสดงจำนวน Likes ปัจจุบันจากตัวแปร _likes
            Text('Likes: $_likes'),
            const SizedBox(height: 12),
            // เปลี่ยนจาก FloatingActionButton เป็นปุ่ม Like ที่เรียกฟังก์ชัน _like เมื่อกด [แก้] เอา tooltip ออกและวางไว้ใน Column
            FilledButton(
              onPressed: _like,
              child: const Text('Like'),
            ),
          ],
        ),
      ),
    );
  }
}