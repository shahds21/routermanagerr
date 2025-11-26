import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

/// -------------------------------------
/// RouterManager:
/// -------------------------------------
class RouterManager {
  RouterManager._privateConstructor();
  static final RouterManager instance = RouterManager._privateConstructor();

  /// مفتاح الملاح navigator key حتى نستخدمه من أي مكان
  final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

  /// دالة للانتقال للصفحة الثانية مع تمرير الاسم
  Future<void>? pushToSecondPage(String name) {
    return navigatorKey.currentState?.push(
      MaterialPageRoute(
        builder: (context) => SecondPage(name: name),
      ),
    );
  }

  /// مثال على دالة للعودة
  void pop() {
    navigatorKey.currentState?.pop();
  }
}

/// -------------------------------------
/// التطبيق الرئيسي
/// -------------------------------------
class MyApp extends StatelessWidget {
  // هنا تحطين الاسم الخاص فيك (مثال: "شهد")
  final String myName = 'شهد';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'RouterManager Demo',
      // فوق نستخدم navigatorKey من RouterManager لكي نتحكم بالتنقّل من أي مكان
      navigatorKey: RouterManager.instance.navigatorKey,
      theme: ThemeData(primarySwatch: Colors.blue),
      home: HomePage(name: myName),
    );
  }
}

/// -------------------------------------
/// الصفحة الأولى (HomePage)
/// تعرض اسمك وتحتوي زر ينقلك للصفحة الثانية
/// -------------------------------------
class HomePage extends StatelessWidget {
  final String name;
  const HomePage({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text('الصفحة الأولى')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('أهلاً بك يا $name',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),
            Text(
              'هذا مثال على RouterManager الذي ينقلك لصفحة ثانية ويمرر اسمك.',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 30),
            ElevatedButton(
              onPressed: () {
                // استدعاء RouterManager للانتقال وتمرير الاسم
                RouterManager.instance.pushToSecondPage(name);
              },
              child: Text('اذهب للصفحة الثانية'),
            ),
            SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                // مثال: تمرير اسم جديد (من حقل إدخال مثلاً)
                RouterManager.instance.pushToSecondPage('اسم جديد');
              },
              child: Text('اذهب مع اسم مختلف (تجريبي)'),
            ),
          ],
        ),
      ),
    );
  }
}


/// -------------------------------------
class SecondPage extends StatelessWidget {
  final String name;
  const SecondPage({Key? key, required this.name}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('الصفحة الثانية'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => RouterManager.instance.pop(),
        ),
      ),
      body: Center(
        child: Text(
          'مرحباً يا $name\nأنت في الصفحة الثانية!',
          style: TextStyle(fontSize: 22),
          textAlign: TextAlign.center,
        ),
      ),
    );
  }
}
