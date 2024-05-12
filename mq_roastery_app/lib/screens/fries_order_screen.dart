import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../order.dart';
import '../order_provider.dart';
import 'coffee_order_screen.dart';
import 'main_home_screen.dart';
import 'size_page.dart';
import 'user_screen.dart';
import"price_page_screen.dart";

class FriesOrderScreen extends StatefulWidget {
  const FriesOrderScreen({super.key});

  @override
  _FriesOrderScreenState createState() => _FriesOrderScreenState();
}

class _FriesOrderScreenState extends State<FriesOrderScreen> {
 List<OrderItem> selectedItems = [];
 double totalPrice = 0.0;

 void _onItemTapped(int index, BuildContext context) {
   final BottomNavigationBarItem item = bottomNavigationBarItems[index];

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
       leading: IconButton(
         icon: const Icon(Icons.arrow_back),
         onPressed: () => Navigator.of(context).pop(),
       ),
       title: Image.asset('assets/logo/mqRoastery Logo.png', height: 50),
       centerTitle: true,
       backgroundColor: Colors.white,
       elevation: 0,
     ),
     body: SingleChildScrollView(
       child: Column(
         children: [
           Padding(
             padding: const EdgeInsets.all(16.0),
             child: Text(
               'Choose Your Fries',
               style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
             ),
           ),
           _buildFriesOption(
               context, 'assets/fries/fries-1.jpeg', 'Normal Fries', 4.0),
           _buildFriesOption(
               context, 'assets/fries/fries-2.jpeg', 'Curly Fries', 4.5),
           _buildFriesOption(context, 'assets/fries/fries-3.jpeg',
               'Sweet Potato Fries', 5.0),
           Padding(
             padding: const EdgeInsets.all(16.0),
             child: ElevatedButton(
               onPressed: () {
                 Provider.of<OrderProvider>(context, listen: false)
                     .setFriesOrder(selectedItems, totalPrice);
                 Navigator.push(
                   context,
                   MaterialPageRoute(
                       builder: (context) => const PricePage(initialPrice: 0)), 
                 );
               },
               style: ElevatedButton.styleFrom(
                 backgroundColor: Color.fromARGB(255, 229, 183, 153),
                 minimumSize: Size(200, 50),
                 textStyle: TextStyle(fontSize: 18),
               ),
               child: Text('Next'),
             ),
           ),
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

  Widget _buildFriesOption(
      BuildContext context, String imagePath, String name, double price) {
    return GestureDetector(
      onTap: () {
        _addItemToOrder(OrderItem(name: name, price: price)); // Add to selected items

        // You might want to navigate to the SizeSelectionScreen here if needed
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
              radius: 120,
            ),
          ),
          Text(name),
        ],
      ),
    );
  }

  void _addItemToOrder(OrderItem item) {
    setState(() {
      selectedItems.add(item);
      totalPrice += item.price;
    });
  }
}