import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:network_image_mock/network_image_mock.dart';
import 'package:cic_test/products_screen/products_screen.dart';

void main() {
  group('Products Screen UI Tests', () {

    testWidgets('Should display AppBar title, Categories, and Search Icon', (WidgetTester tester) async {

      // 1. السحر هنا: بنقول للروبوت يمسك الشاشة بالطول (موبايل عادي)
      // tester.view.physicalSize = const Size(1080, 1920);
      // tester.view.devicePixelRatio = 1.0;

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(const MaterialApp(
          home: Scaffold(body: ProductsScreen()),
        ));

        expect(find.text('Kicker'), findsOneWidget);
        expect(find.text('Explore'), findsOneWidget);
        expect(find.text('Popular'), findsOneWidget);
        expect(find.byIcon(Icons.search), findsOneWidget);
      });

      // 2. بنرجع إعدادات الشاشة لأصلها بعد ما التست يخلص عشان ميأثرش على باقي الاختبارات
      // addTearDown(tester.view.resetPhysicalSize);
    });

    testWidgets('Should be able to enter text in the Search field', (WidgetTester tester) async {

      // بنعمل نفس الحركة هنا كمان
      // tester.view.physicalSize = const Size(1080, 1920);
      // tester.view.devicePixelRatio = 1.0;

      await mockNetworkImagesFor(() async {
        await tester.pumpWidget(const MaterialApp(
          home: Scaffold(body: ProductsScreen()),
        ));

        final searchField = find.byType(TextFormField);
        expect(searchField, findsOneWidget);

        await tester.enterText(searchField, 'Nike Air');
        await tester.pump();

        expect(find.text('Nike Air'), findsOneWidget);
      });

      addTearDown(tester.view.resetPhysicalSize);
    });

  });
}