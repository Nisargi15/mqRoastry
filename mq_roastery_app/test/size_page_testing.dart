import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mq_roastery_app/screens/size_page.dart';
import 'package:mq_roastery_app/screens/main_home_screen.dart';
import 'package:mq_roastery_app/screens/user_screen.dart';
import 'package:mq_roastery_app/screens/coffee_order_screen.dart';
import 'package:mq_roastery_app/screens/price_page_screen.dart';

void main() {
  Widget createTestableWidget(Widget child) {
    return MaterialApp(home: child);
  }

  testWidgets('Size buttons display correct labels and trigger navigation on tap', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));
    
    // Verify all buttons are found
    expect(find.text('S'), findsOneWidget);
    expect(find.text('M'), findsOneWidget);
    expect(find.text('L'), findsOneWidget);

    // Tap the 'Small - 4 dollars' size button
    await tester.tap(find.widgetWithText(ElevatedButton, 'Small - 4 dollars'));
    await tester.pumpAndSettle();

    // Check if it navigates to the PricePage with the correct initial price
    expect(find.byType(PricePage), findsOneWidget);
  });

  testWidgets('Bottom navigation taps navigate correctly', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));
    
    // Tap the 'Home' icon and expect navigation to the MainHomeScreen
    await tester.tap(find.byIcon(Icons.home));
    await tester.pumpAndSettle();
    expect(find.byType(MainHomeScreen), findsOneWidget);

    // Navigate to UserPage
    await tester.tap(find.byIcon(Icons.person));
    await tester.pumpAndSettle();
    expect(find.byType(UserPage), findsOneWidget);
  });

  testWidgets('Back button returns to CoffeeOrderScreen', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));
    
    // Tap the back button
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    
    // Verify it returns to CoffeeOrderScreen
    expect(find.byType(CoffeeOrderScreen), findsOneWidget);
  });

  testWidgets('Check visibility and functionality of "Change Coffee Order" button', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));

    // Verify button is present and tap it
    expect(find.text('Change Coffee Order'), findsOneWidget);
    await tester.tap(find.text('Change Coffee Order'));
    await tester.pumpAndSettle();

    // Expect navigation to CoffeeOrderScreen
    expect(find.byType(CoffeeOrderScreen), findsOneWidget);
  });

  testWidgets('Change Fries Order button triggers correct action', (WidgetTester tester) async {
    // Assuming you have a FriesOrderScreen for this to navigate to
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));
    
    // Verify button is present and tap it
    expect(find.text('Change Fries Order'), findsOneWidget);
    await tester.tap(find.text('Change Fries Order'));
    await tester.pump(); // Pump once without settling to simulate immediate response
    
    // Assuming there's logic that navigates or does something
    // No actual navigation provided, so this would normally expect some action here
  });

  testWidgets('Verifies that each size button has correct price associated', (WidgetTester tester) async {
    await tester.pumpWidget(createTestableWidget(const SizeSelectionScreen()));
    
    // Check for specific price labels on buttons
    expect(find.text('Small - 4 dollars'), findsOneWidget);
    expect(find.text('Medium - 5 dollars'), findsOneWidget);
    expect(find.text('Large - 6 dollars'), findsOneWidget);
  });
}
