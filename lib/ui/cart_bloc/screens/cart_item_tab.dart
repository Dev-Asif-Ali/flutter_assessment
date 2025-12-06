import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cart_bloc.dart';
import '../cart_event.dart';
import '../cart_state.dart';

class CartItemTab extends StatelessWidget {
  final Map<String, dynamic> item;
  const CartItemTab({super.key, required this.item});


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(item['name'], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          Text("Price (Incl 12.5% Tax): £${item['price']}", style: const TextStyle(fontSize: 16)),
          const SizedBox(height: 20),


          Row(
            children: [
              ElevatedButton.icon(
                onPressed: () {
                  context.read<CartBloc>().add(AddItem(item['id'], item['name'], item['price']));
                },
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text("Add to Cart"),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  context.read<CartBloc>().add(RemoveOne(item['id']));
                },
                child: const Text("Remove One"),
              )
            ],
          ),


          const SizedBox(height: 30),
          const Text("Item in Cart:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),


          BlocBuilder<CartBloc, CartState>(builder: (context, state) {
            final found = state.items.where((e) => e.id == item['id']).toList();
            if (found.isEmpty) {
              return const Text("Not added yet");
            }
            final it = found.first;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Quantity: ${it.qty}", style: const TextStyle(fontSize: 16)),
                Text("Line Total: £${it.total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
                Text("Tax Amount: £${it.tax.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
              ],
            );
          })
        ],
      ),
    );
  }
}