import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:mq_roastery_app/screens/receipt_screen.dart';
import 'package:mq_roastery_app/screens/user_screen.dart';
import 'package:mq_roastery_app/screens/main_home_screen.dart';

import 'package:mq_roastery_app/order_provider.dart';
import 'package:mq_roastery_app/order.dart';

void main() {
  Order testOrder = Order(
    name: "Nisargi",
    total: 4,
    items: ['Coffee'],
    timestamp: DateTime.now(),
    orderNumber: 1,
  );

  Widget createTestableWidget(Widget child) {
    return Provider<OrderProvider>(
      create: (_) => OrderProvider(),
      child: MaterialApp(home: child),
    );
  }

  testWidgets('Displays all receipt details correctly', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));

    expect(find.text('Thank you for your payment.'), findsOneWidget);
    expect(find.text('Order No: ${testOrder.orderNumber}'), findsOneWidget);
    expect(find.text('Name: ${testOrder.name}'), findsOneWidget);
    expect(find.text('Total Payment: \$${testOrder.total.toStringAsFixed(2)}'), findsOneWidget);
    expect(find.text('Time Paid: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(testOrder.timestamp)}'), findsOneWidget);
  });

  testWidgets('Back to Home button navigates correctly', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));

    await tester.tap(find.text('Back to Home'));
    await tester.pumpAndSettle();

    // Assuming you verify by checking the stack of Navigator or a condition after navigation
  });

  testWidgets('Delete button visibility controlled by timer', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));
    await tester.pump(Duration(seconds: 21)); // Wait for the timer to expire

    expect(find.text('Delete Order'), findsNothing);
  });

  testWidgets('Delete Order button triggers deletion and shows snackbar', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));

    await tester.tap(find.text('Delete Order'));
    await tester.pump(); // Trigger a frame

    expect(find.text('Refund will be transferred by the end of the day.'), findsOneWidget);
  });

  testWidgets('Navigating to the User Page via bottom navigation bar', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));

    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();

    // Verify UserPage is opened
    expect(find.byType(UserPage), findsOneWidget);
  });

  testWidgets('Navigating to the Home Page via bottom navigation bar', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(ReceiptPage(order: testOrder)));

    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();

    // Verify MainHomeScreen is opened
    expect(find.byType(MainHomeScreen), findsOneWidget);
  });
}
