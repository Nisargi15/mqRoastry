import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'package:mq_roastery_app/screens/coffee_order_screen.dart';
import 'package:mq_roastery_app/screens/size_page.dart';
import "package:mq_roastery_app/screens/user_screen.dart";

void main() {
  Widget createTestableWidget(Widget child) {
    return Provider<OrderProvider>(
      create: (_) => OrderProvider(),
      child: MaterialApp(home: child),
    );
  }

  testWidgets('Tapping on coffee option adds it to order and navigates to SizeSelectionScreen', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(CoffeeOrderScreen()));

    // Tap on the first coffee option
    await tester.tap(find.text('Espresso'));
    await tester.pumpAndSettle(); // Finish the animations

    // Verify that navigation has occurred
    expect(find.byType(SizeSelectionScreen), findsOneWidget);
  });

  testWidgets('Navigating using bottom navigation bar works', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(CoffeeOrderScreen()));

    // Tap on the 'User' button
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    // Assert navigation to UserPage
    expect(find.byType(UserPage), findsOneWidget);
  });
}
