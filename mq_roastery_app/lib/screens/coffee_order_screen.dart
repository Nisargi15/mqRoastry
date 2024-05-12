import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../order.dart';
import '../order_provider.dart';
import 'fries_order_screen.dart';
import 'main_home_screen.dart';
import 'size_page.dart';
import 'user_screen.dart';

class CoffeeOrderScreen extends StatefulWidget {
  const CoffeeOrderScreen({super.key});

  @override
  _CoffeeOrderScreenState createState() => _CoffeeOrderScreenState();
}

class _CoffeeOrderScreenState extends State<CoffeeOrderScreen> {
  List<OrderItem> selectedItems = [];

  // Bottom Navigation Bar Logic (Remains the same)
  void _onItemTapped(int index, BuildContext context) {
    final BottomNavigationBarItem item = bottomNavigationBarItems[index];

    if (item.label == 'Home') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) =>const MainHomeScreen()),
      );
    } else if (item.label == 'Deals') {
      // Add navigation for your Deals screen here
    } else if (item.label == 'User') {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const UserPage()),
      );
    } // No need for else if (item.label == 'Order') as it's the current screen
  }

  static const List<BottomNavigationBarItem> bottomNavigationBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Order'),
    BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
  ];

  // Build Method
  @override
  Widget build(BuildContext context) {
     double totalPrice = Provider.of<OrderProvider>(context).coffeeTotal;
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => MainHomeScreen()),
          ),
        ),
        title: Image.asset('assets/logo/mqRoastery Logo.png', height: 50),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
       body: Column(
        children: [
          const Text(
            'Coffee',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          Expanded(
            child: GridView.count(
              crossAxisCount: 2,
              children: <Widget>[
                _buildCoffeeOption(
                    context, 'Espresso', 'assets/coffee/Espresso.jpg', 5.99),
                _buildCoffeeOption(
                    context, 'Latte', 'assets/coffee/Latte.jpg', 6.99),
                _buildCoffeeOption(
                    context, 'Mocha', 'assets/coffee/Mocha.jpg', 7.99),
                _buildCoffeeOption(context, 'Cappuccino',
                    'assets/coffee/Cappuccino.png', 6.49),
              ],
            ),
          ),
          TextButton(
            onPressed: () {
              Provider.of<OrderProvider>(context, listen: false)
                  .setCoffeeOrder(selectedItems, totalPrice);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FriesOrderScreen(),
                ),
              );
            },
            child: const Text('Now get fries just at 4 dollars!'),
          ),
        ],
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

  // Coffee Option Widget
  Widget _buildCoffeeOption(
      BuildContext context, String name, String imagePath, double price) {
    return GestureDetector(
      onTap: () {
        _addItemToOrder(OrderItem(name: name, price: price));
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const SizeSelectionScreen()),
        );
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Expanded(
            child: CircleAvatar(
              backgroundImage: AssetImage(imagePath),
              radius: 60,
            ),
          ),
          Text(name),
        ],
      ),
    );
  }

  // Add Item to Order
  void _addItemToOrder(OrderItem item) {
    setState(() {
      selectedItems.add(item);
    });
  }
}
