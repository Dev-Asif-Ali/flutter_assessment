import 'package:flutter/material.dart';

class OrderDetailsScreen extends StatelessWidget {
  final int orderId;
  final List<dynamic> items;

  const OrderDetailsScreen({
    Key? key,
    required this.orderId,
    required this.items,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double total = 0;
    items.forEach((e) => total += (e.price * e.qty));

    return Scaffold(
      appBar: AppBar(title: Text("Order #$orderId Details")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Order ID: $orderId",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            Text("Items", style: TextStyle(fontSize: 18)),
            Divider(),

            Expanded(
              child: ListView(
                children: items.map((item) {
                  return ListTile(
                    title: Text(item.itemName ?? "Item"),
                    subtitle: Text("Qty: ${item.qty}"),
                    trailing: Text("£${(item.qty * item.price).toStringAsFixed(2)}"),
                  );
                }).toList(),
              ),
            ),

            Divider(),
            Text("Total Amount: £${total.toStringAsFixed(2)}",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }
}