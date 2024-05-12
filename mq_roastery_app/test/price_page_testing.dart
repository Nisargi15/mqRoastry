import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/screens/price_page_screen.dart';
import 'package:mq_roastery_app/order_provider.dart';
import"package:mq_roastery_app/screens/receipt_screen.dart";

void main() {
  Widget createTestableWidget(Widget child) {
    return Provider<OrderProvider>(
      create: (_) => OrderProvider(),
      child: MaterialApp(home: child),
    );
  }

  testWidgets('Price addition updates totalPrice and displays it', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(PricePage(initialPrice: 4)));

    // Tap the 'Add More' button
    await tester.tap(find.text('Add More'));
    await tester.pumpAndSettle();

    // Check if the total price is updated correctly
    expect(find.text('Total Price: \$20'), findsOneWidget);
  });

  testWidgets('Save Order button triggers saving logic', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(PricePage(initialPrice: 8)));

    // Fill the name text field
    await tester.enterText(find.byType(TextField), 'John Doe');
    await tester.pump();

    // Tap the 'Save Order' button
    await tester.tap(find.text('Save Order'));
    await tester.pumpAndSettle();

    // Check if the snackbar appears with the correct text
    expect(find.text('Order Saved'), findsOneWidget);
  });

  testWidgets('Cancel Order button clears the order and shows snackbar', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(PricePage(initialPrice: 10)));

    // Tap the 'Cancel Order' button
    await tester.tap(find.text('Cancel Order'));
    await tester.pumpAndSettle();

    // Check if the snackbar appears with the correct text
    expect(find.text('Order Cancelled'), findsOneWidget);
    // Verify that total price is reset
    expect(find.text('Total Price: \$0.0'), findsOneWidget);
  });

  testWidgets('Pay Now button navigates to the ReceiptPage', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(PricePage(initialPrice: 10)));

    // Tap the 'Pay Now' button
    await tester.tap(find.text('Pay Now'));
    await tester.pumpAndSettle();

    // Verify navigation to the ReceiptPage
    expect(find.byType(ReceiptPage), findsOneWidget); // Assuming ReceiptScreen is the correct widget
  });
}
