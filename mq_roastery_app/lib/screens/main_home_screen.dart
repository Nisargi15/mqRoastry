import 'package:flutter/material.dart';
import 'fries_order_screen.dart';
import 'coffee_order_screen.dart';
import "user_screen.dart";


class MainHomeScreen extends StatelessWidget {
  const MainHomeScreen({super.key});

  void _onItemTapped(int index, BuildContext context) {
    final BottomNavigationBarItem item = bottomNavigationBarItems[index];

    if (item.label == 'Home') { 
      // No navigation needed as this is the current screen
    } else if (item.label == 'Deals') {
      // Add navigation for your Deals screen here
    } else if (item.label == 'User') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const UserPage()),
      );
    } else if (item.label == 'Order') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const CoffeeOrderScreen()),
      );
    }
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
        backgroundColor: Colors.white,
        elevation: 0,
        title: Image.asset('assets/logo/mqRoastery Logo.png', height: 50),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: const TextField(
                decoration:const InputDecoration(
                  labelText: 'Search',
                  suffixIcon: Icon(Icons.search),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                '“Beethoven was such a coffee enthusiast that he\'d count out exactly 60 beans per cup before making his brew.”',
                style: TextStyle(fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
            ),
            _buildClickableImage(context, 'assets/Items/Drinks.png', 'Drinks'),
            _buildClickableImage(context, 'assets/Items/Fries.png', 'Fries'),
            _buildFindUsButton(context),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: bottomNavigationBarItems,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }

  Widget _buildClickableImage(BuildContext context, String imagePath, String label) {
    return GestureDetector(
      onTap: () {
        if (label == 'Drinks') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => CoffeeOrderScreen()),
          );
        } else if (label == 'Fries') {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => FriesOrderScreen()),
          );
        } else {
          // Implement other navigations if needed
        }
      },
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Image.asset(imagePath, height: 150),
          ),
          Text(label, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  // Find Us Button
 Widget _buildFindUsButton(BuildContext context) { // Pass context here
  return Padding(
    padding: const EdgeInsets.all(16.0),
    child: ElevatedButton(
      onPressed: () {
        _showLocationImage(context);
      },
      child: const Text('Find Us'),
    ),
  );
}

  // Function to show location image
  void _showLocationImage(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          child: Image.asset('assets/mq-campus-map.png'), // Replace with your actual image path
        );
      },
    );
  }

}

