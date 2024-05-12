class Order {
 final String name;
 final double total;
 final List<String> items;
 final DateTime timestamp;
 final int orderNumber; 

 Order({
   required this.name,
   required this.total,
   required this.items,
   required this.timestamp,
   required this.orderNumber, 
 });

 Map<String, dynamic> toMap() {
   return {
     'name': name,
     'total': total,
     'items': items,
     'timestamp': timestamp.toIso8601String(),
     'orderNumber': orderNumber, 
   };
 }

 factory Order.fromMap(Map<String, dynamic> map) {
   return Order(
     name: map['name'],
     total: map['total'],
     items: List<String>.from(map['items']),
     timestamp: DateTime.parse(map['timestamp']),
     orderNumber: map['orderNumber'],
   );
 }
}
class OrderItem {  // New class to represent individual items in an order
  final String name;
  final double price;

  OrderItem({required this.name, required this.price});
}