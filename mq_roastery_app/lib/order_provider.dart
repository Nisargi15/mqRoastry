import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'order.dart';

class OrderProvider with ChangeNotifier {
  final List<Order> _orders = [];
  int _nextOrderNumber = 1;
  List<OrderItem> _coffeeOrder = [];
  List<OrderItem> _friesOrder = [];
  double _coffeeTotal = 0.0;
  double _friesTotal = 0.0;
  double _totalPrice = 0.0; // Add _totalPrice to OrderProvider

  double get totalPrice => _totalPrice;

  void updateTotalPrice(double newPrice) {
    _totalPrice = newPrice;
    notifyListeners();
  }

  OrderProvider() {
    _loadNextOrderNumber();
  }

  List<Order> get orders => _orders;

  int get nextOrderNumber => _nextOrderNumber;
  List<OrderItem> get coffeeOrder => _coffeeOrder;
  double get coffeeTotal => _coffeeTotal;
  List<OrderItem> get friesOrder => _friesOrder;
  double get friesTotal => _friesTotal;

  void setCoffeeOrder(List<OrderItem> items, double price) {
    _coffeeOrder = items;
    _coffeeTotal = price;
    notifyListeners();
  }

  void setFriesOrder(List<OrderItem> items, double price) {
    _friesOrder = items;
    _friesTotal = price;
    notifyListeners();
  }

  void addOrder(Order order) {
    _orders.add(order);
    _nextOrderNumber++;
    _saveNextOrderNumber();
    notifyListeners();
  }
 void removeOrder(Order order) {
    _orders.remove(order); // Remove from the list of orders
    notifyListeners();     // Notify listeners about the change
     }
  Future<void> _loadNextOrderNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    _nextOrderNumber = prefs.getInt('nextOrderNumber') ?? 1;
  }
 
  Future<void> _saveNextOrderNumber() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('nextOrderNumber', _nextOrderNumber);
  }
  
}

