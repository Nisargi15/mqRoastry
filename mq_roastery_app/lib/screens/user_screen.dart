import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:mq_roastery_app/order.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'main_home_screen.dart';
import 'coffee_order_screen.dart';
import"package:mq_roastery_app/theme_provider.dart";

class UserPage extends StatefulWidget {
  // Remove the order argument from the constructor
  const UserPage({Key? key}) : super(key: key); // No positional argument

  @override
  _UserPageState createState() => _UserPageState();
}

class _UserPageState extends State<UserPage> {
  int _selectedIndex = 3;

  static const List<BottomNavigationBarItem> bottomNavigationBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Order'),
    BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;

      final BottomNavigationBarItem item = bottomNavigationBarItems[index];
      if (item.label == 'Home') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainHomeScreen()),
        );
      } else if (item.label == 'Deals') {
        // Add navigation for your Deals screen here
      } else if (item.label == 'Order') {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const CoffeeOrderScreen()),
        );
      }
      // No navigation for 'User' as it's the current screen
    });
  }

  @override
 Widget build(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context);
    final orders = orderProvider.orders; // Get the list of orders
    final themeProvider = Provider.of<ThemeProvider>(context);
    return Scaffold(
     appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Image.asset('assets/logo/mqRoastery Logo.png', height: 50),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildUserButton('Personal Details'),
          const SizedBox(height: 30),
          _buildViewOrderButton(orders),
          const SizedBox(height: 30),
          _buildThemeButton(themeProvider),
        ],
      ),
    ),
      bottomNavigationBar: BottomNavigationBar(
        items: bottomNavigationBarItems,
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.black,
        unselectedItemColor: Colors.black,
        backgroundColor: Colors.white,
        showSelectedLabels: true,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: _onItemTapped,
      ),
    );
  }
   Widget _buildUserButton(String label) {
    return ElevatedButton(
      onPressed: () {
        if (label == 'Personal Details') {
          // TODO: Implement navigation for Personal Details
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 229, 183, 153),
        minimumSize: const Size(200, 60),
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }

   Widget _buildViewOrderButton(List<Order> orders) { 
         return ElevatedButton(
      onPressed: () {
        if (orders.isNotEmpty) {
          showDialog(
            context: context,
            builder: (context) => AlertDialog(
              title: const Text('Order History'),
              content: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min, 
                children: orders.map((order) { 
                  return Text(
                    'Order No: ${order.orderNumber}\n'
                    'Name: ${order.name}\n'
                    'Total: \$${order.total.toStringAsFixed(2)}\n'
                    'Items: ${order.items.join(', ')}\n'
                    'Time: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(order.timestamp)}\n\n',
                  );
                }).toList(),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('No order placed yet.'),
              duration: Duration(seconds: 5),
            ),
          );
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 229, 183, 153),
        minimumSize: const Size(200, 60),
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: const Text('View Order', textAlign: TextAlign.center),
    );
  }
  Widget _buildThemeButton(ThemeProvider themeProvider) {
    return ElevatedButton(
      onPressed: () {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Choose Theme'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                RadioListTile<ThemeMode>(
                  title: const Text('Light'),
                  value: ThemeMode.light,
                  groupValue: themeProvider.getThemeMode(),
                  onChanged: (value) => themeProvider.setThemeMode(value!),
                ),
                RadioListTile<ThemeMode>(
                  title: const Text('Dark'),
                  value: ThemeMode.dark,
                  groupValue: themeProvider.getThemeMode(),
                  onChanged: (value) => themeProvider.setThemeMode(value!),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color.fromARGB(255, 229, 183, 153),
        minimumSize: const Size(200, 60),
        textStyle: const TextStyle(fontSize: 18),
      ),
      child: const Text('Change Theme', textAlign: TextAlign.center),
    );
  }
}
