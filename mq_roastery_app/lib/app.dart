// app.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/theme_provider.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'package:mq_roastery_app/screens/user_screen.dart'; // Import UserPage
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => OrderProvider(),
      child: MaterialApp(
        title: 'MQ Roastery App',
        // Pass the navigatorKey
        navigatorKey: navigatorKey, 
        theme: Provider.of<ThemeProvider>(context).getTheme(),
        home: const UserPage(), 
      ),
    );
  }
}