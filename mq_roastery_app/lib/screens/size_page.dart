import 'package:flutter/material.dart';
import 'coffee_order_screen.dart'; 
import 'price_page_screen.dart'; 
import "main_home_screen.dart";
import"user_screen.dart";

class SizeSelectionScreen extends StatelessWidget {
  const SizeSelectionScreen({super.key});
    void _onItemTapped(int index, BuildContext context) {
    final BottomNavigationBarItem item =
        bottomNavigationBarItems[index]; // Use a local list for items

    if (item.label == 'Home') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MainHomeScreen()),
      );
    } else if (item.label == 'Deals') {
      // Add navigation for your Deals screen here
    } else if (item.label == 'User') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const UserPage()),
      );
    }
    else if (item.label == 'Order') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CoffeeOrderScreen()),
      );
    }
    // No need for else if (item.label == 'Order') as it's the current screen
  }

  static const List<BottomNavigationBarItem> bottomNavigationBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Order'),
    BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => CoffeeOrderScreen())),
        ),
        title: Image.asset('assets/logo/mqRoastery Logo.png', height: 50),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Select Your Size', style:TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ButtonBar(
            alignment: MainAxisAlignment.center,
            children: [
              _sizeButton(context, 'S', 'Small - 4 dollars', const Color(0xFFF8DBBD), 4),
              _sizeButton(context, 'M', 'Medium - 5 dollars', const Color(0xFFF0CBA8), 5),
              _sizeButton(context, 'L', 'Large - 6 dollars', const Color(0xFFE4CDA7), 6),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              ElevatedButton(
                onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => CoffeeOrderScreen())),
                child: const Text('Change Coffee Order'),
              ),
              ElevatedButton(
                onPressed: () {
                  //  add navigation logic to Fries Order Page
                },
                child: const Text('Change Fries Order'),
              ),
            ],
          )
        ],
      ),
       bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Order'),
          BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
          ],
              selectedItemColor: Colors.black,
              unselectedItemColor: Colors.black,
              backgroundColor: Colors.white,
              showSelectedLabels: true,  // Ensures labels are shown for the selected tab
              showUnselectedLabels: true,  // Ensures labels are shown for the unselected tabs
              type: BottomNavigationBarType.fixed, 
              onTap:(index) => _onItemTapped(index, context),

      ),
    );
  }

  Widget _sizeButton(BuildContext context, String size, String label, Color bgColor, int price) {
    return ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => PricePage(initialPrice: price)), 
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: bgColor,
        minimumSize: const Size(180, 180),  // Double the size
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20), // Add padding
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            size, 
            style: const TextStyle(
              fontSize: 48, // Increase font size
              fontWeight: FontWeight.bold,
            )
          ),
          const SizedBox(height: 10), // Add space between size and label
          Text(label, style: const TextStyle(fontSize: 18)), // Increase label font size
        ],
      ),
    );
  }
}
