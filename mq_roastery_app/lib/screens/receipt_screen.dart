import 'dart:async';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import 'package:mq_roastery_app/order.dart';
import 'package:mq_roastery_app/order_provider.dart';
import 'main_home_screen.dart';
import 'user_screen.dart';
class ReceiptPage extends StatefulWidget {
  final Order order;

  const ReceiptPage({super.key, required this.order});

  @override
  _ReceiptPageState createState() => _ReceiptPageState();
}

class _ReceiptPageState extends State<ReceiptPage> {
  int _selectedIndex = 1;
  late Timer _deletionTimer;
  bool _canDelete = true; // Flag to control button visibility

  @override
  void initState() {
    super.initState();
    _startDeletionTimer();
  }

  @override
  void dispose() {
    _deletionTimer.cancel();
    super.dispose();
  }

  void _startDeletionTimer() {
    _deletionTimer = Timer(const Duration(seconds: 20), () {
      setState(() {
        _canDelete = false;
      });
    });
  }

  void _deleteOrder(BuildContext context) {
    final orderProvider = Provider.of<OrderProvider>(context, listen: false);
    orderProvider.removeOrder(widget.order); 

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Refund will be transferred by the end of the day.')),
    );
  }

  void _onItemTapped(int index, BuildContext context) {
    setState(() {
      _selectedIndex = index;
    });
    if (index == 0) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const MainHomeScreen()),
      );
    } else if (index == 2) {
      // Add navigation for your Deals screen here
    } else if (index == 3) {
      _navigateToUserPage(context); 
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
        title: const Text('Receipt'),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Thank you for your payment.',
                style: TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 20),
              Text('Order No: ${widget.order.orderNumber}'),
              Text('Name: ${widget.order.name}'),
              Text(
                  'Total Payment: \$${widget.order.total.toStringAsFixed(2)}'),
              Text(
                  'Time Paid: ${DateFormat('yyyy-MM-dd HH:mm:ss').format(widget.order.timestamp)}'),
              const SizedBox(height: 20),
              ElevatedButton( 
                onPressed: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                        builder: (context) => const MainHomeScreen()),
                    (route) => false,
                  );
                },
                child: const Text('Back to Home'),
              ),
              Visibility(
                visible: _canDelete,
                child: ElevatedButton(
                  onPressed: () => _deleteOrder(context),
                  child: const Text('Delete Order'),
                ),
              ),
            ],
          ),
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
        onTap: (index) => _onItemTapped(index, context),
      ),
    );
  }

  void _navigateToUserPage(BuildContext context) {
    Provider.of<OrderProvider>(context, listen: false).addOrder(widget.order);

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const UserPage()),
      (route) => route.isFirst,
    );
  }
}
