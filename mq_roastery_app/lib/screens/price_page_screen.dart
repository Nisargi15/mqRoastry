import 'package:flutter/material.dart';
import 'package:logger/logger.dart';
import 'package:provider/provider.dart';

import 'package:mq_roastery_app/order.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'main_home_screen.dart';
import 'receipt_screen.dart';
import 'user_screen.dart';

class PricePage extends StatefulWidget {
  final int initialPrice;

  const PricePage({Key? key, required this.initialPrice}) : super(key: key);

  @override
  _PricePageState createState() => _PricePageState();
}

class _PricePageState extends State<PricePage> {
  int _orderNumberCounter = 1;
  final TextEditingController _nameController = TextEditingController();
  final Logger _logger = Logger();
  List<int> prices = [];
  double totalPrice = 0.0;
  int _selectedIndex = 1;

  static const List<BottomNavigationBarItem> bottomNavigationBarItems = [
    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.coffee), label: 'Order'),
    BottomNavigationBarItem(icon: Icon(Icons.local_offer), label: 'Deals'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User'),
  ];

  @override
  void initState() {
    super.initState();
    addPrice(widget.initialPrice);
    _resetOrderNumberCounterIfNeeded();
  }

  void addPrice(int price) {
    setState(() {
      prices.add(price);
      totalPrice += price;
    });
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const MainHomeScreen()));
    } else if (index == 3) {
      Navigator.pushReplacement(context,
          MaterialPageRoute(builder: (context) => const UserPage()));
    }
  }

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
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text('Total Price: \$${totalPrice}',
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Your Name',
                border: OutlineInputBorder(),
                suffixIcon: Icon(Icons.person),
              ),
            ),
          ),
          ElevatedButton(
            onPressed: saveOrder,
            child: const Text('Save Order'),
          ),
          ElevatedButton(
            onPressed: () {
              addPrice(widget.initialPrice);
            },
            child: const Text('Add More'),
          ),
          ElevatedButton(
            onPressed: payNow,
            child: const Text('Pay Now'),
          ),
           ElevatedButton( // New Cancel Order button
            onPressed: cancelOrder,
            child: const Text('Cancel Order'),
          ),
        ],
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

  void saveOrder() {
    if (_nameController.text.isNotEmpty) {
      _logger.d(
          'Order saved for ${_nameController.text} at total \$${totalPrice}');
          ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order Saved')),
    );
    } else {
      _logger.d('No name entered');
    }
  }
void cancelOrder() {
    // Clear the order data
    setState(() {
      _nameController.clear();
      prices.clear();
      totalPrice = 0.0;
    });

    // Optionally, navigate back to the previous screen
    Navigator.of(context).pop();

    // Show a confirmation or feedback message (e.g., Snackbar)
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Order Cancelled')),
    );
  }

  void payNow() {
    // Create the Order object with details (totalPrice is already a double)
   Order order = Order(
      name: _nameController.text,
      total: totalPrice.toDouble(),
      items: prices.map((price) => '\$$price').toList(),
      timestamp: DateTime.now(),
      orderNumber: Provider.of<OrderProvider>(context, listen: false).nextOrderNumber, // Use the nextOrderNumber from the provider
    );


    // Update the order in the OrderProvider
    Provider.of<OrderProvider>(context, listen: false).addOrder(order);

    // Navigate to the ReceiptPage (passing the order object)
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ReceiptPage(order: order), 
      ),
    );
  }


  int generateOrderNumber() {
    return _orderNumberCounter++;
  }

  void _resetOrderNumberCounterIfNeeded() {
    final now = DateTime.now();
    final lastOrderDate = DateTime(now.year, now.month, now.day - 1); // Yesterday

    if (now.isAfter(lastOrderDate)) {
      _orderNumberCounter = 1;
    }
  }
}
