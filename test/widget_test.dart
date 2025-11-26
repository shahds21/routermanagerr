import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:routermanager/main.dart';

void main() {
  testWidgets('Home -> Second page navigation shows name', (WidgetTester tester) async {
    // Build our app (لا نستخدم const لتجنب مشاكل الكونستركتور إذا لم يكن معرفاً const)
    await tester.pumpWidget(MyApp());


    expect(find.text('أهلاً بك يا شهد'), findsOneWidget);


    expect(find.text('اذهب للصفحة الثانية'), findsOneWidget);

    await tester.tap(find.text('اذهب للصفحة الثانية'));
    await tester.pumpAndSettle();

    expect(find.text('مرحباً يا شهد\nأنت في الصفحة الثانية!'), findsOneWidget);
  });
}
