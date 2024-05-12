import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/theme_provider.dart';
import 'package:mq_roastery_app/screens/user_screen.dart'; // Import your UserPage screen
import"package:mq_roastery_app/app.dart";

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const App(),
    ),
  );
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MQ Roastery App',
      theme: Provider.of<ThemeProvider>(context).getTheme(), // Use theme from Provider
      home: const UserPage(), // Start with the UserPage
    );
  }
}
