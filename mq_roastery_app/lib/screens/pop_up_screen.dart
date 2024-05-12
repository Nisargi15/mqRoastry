import 'package:flutter/material.dart';


class PopUpScreen extends StatelessWidget {
  // Adding a key parameter to the constructor
  const PopUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: DecoratedBox(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/logo/mqRoastery bg.png"), // Ensure this path is correct
            fit: BoxFit.cover,
          ),
        ),
        child: Stack(
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: Padding(
                padding: EdgeInsets.only(top: 20), // Add padding to adjust the position from the top
                child: Image(image: AssetImage('assets/logo/Macquarie-University-logo.png')),
              ),
            ),
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Image(image: AssetImage('assets/logo/mqRoastery Logo.png')),
                  SizedBox(height: 20),
                  // The Macquarie University logo is moved out from here
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
