import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'package:mq_roastery_app/screens/fries_order_screen.dart';
import 'package:mq_roastery_app/screens/price_page_screen.dart';

void main() {
  Widget createTestableWidget(Widget child) {
    return Provider<OrderProvider>(
      create: (_) => OrderProvider(),
      child: MaterialApp(home: child),
    );
  }

  testWidgets('Tapping on a fries option updates the total price', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(FriesOrderScreen()));

    // Assume that the initial price is 0.0
    expect(find.text('\$0.0'), findsOneWidget);

    // Tap on the 'Normal Fries' option
    await tester.tap(find.text('Normal Fries'));
    await tester.pumpAndSettle();

    // Verify the total price is updated (assuming each tap adds to the total)
    expect(find.text('\$4.0'), findsOneWidget);
  });

  testWidgets('Next button navigates to PricePage', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(FriesOrderScreen()));

    // Tap on the 'Next' button
    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    // Verify that navigation has occurred to the PricePage
    expect(find.byType(PricePage), findsOneWidget);
  });
}
