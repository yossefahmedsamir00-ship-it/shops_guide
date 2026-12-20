import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:shops_guide/main.dart';

void main() {
  testWidgets('التطبيق بيفتح وبيعرض المحلات', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopsApp());

    expect(find.text('دليل محلات المنطقة'), findsOneWidget);
    expect(find.text('عدد المحلات: 33'), findsOneWidget);
    expect(find.text('زومبا جيم'), findsOneWidget);
  });

  testWidgets('البحث بكلمة "صيدلية" بيعرض الصيدليات بس',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ShopsApp());

    await tester.enterText(find.byType(TextField), 'صيدلية');
    await tester.pump();

    expect(find.text('عدد المحلات: 5'), findsOneWidget);
    expect(find.text('صيدلية سفنكس'), findsOneWidget);
  });

  testWidgets('البحث بكلمة غلط بيعرض رسالة مفيش نتايج',
      (WidgetTester tester) async {
    await tester.pumpWidget(const ShopsApp());

    await tester.enterText(find.byType(TextField), 'كورة');
    await tester.pump();

    expect(find.text('عدد المحلات: 0'), findsOneWidget);
    expect(find.text('مفيش نتايج مطابقة'), findsOneWidget);
  });

  testWidgets('الدوس على محل بيفتح شاشة التفاصيل', (WidgetTester tester) async {
    await tester.pumpWidget(const ShopsApp());

    await tester.tap(find.text('زومبا جيم'));
    await tester.pumpAndSettle();

    expect(find.text('العنوان'), findsOneWidget);
    expect(find.text('التليفون'), findsOneWidget);
  });
}
