import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';

import '../cart_bloc.dart';
import '../cart_state.dart';
import 'cart_item_tab.dart';


class CartScreen extends StatelessWidget {
  final List<Map<String, dynamic>> sampleItems = const [
    {"id": 1, "name": "Item 1", "price": 10.0},
    {"id": 2, "name": "Item 2", "price": 7.5},
    {"id": 3, "name": "Item 3", "price": 5.0},
    {"id": 4, "name": "Item 4", "price": 2.5},
    {"id": 5, "name": "Item 5", "price": 3.0},
  ];


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: sampleItems.length,
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Cart"),
          bottom: TabBar(
            isScrollable: true,
            tabs: sampleItems.map((e) => Tab(text: e["name"])).toList(),
          ),
        ),
        body: TabBarView(
          children: sampleItems.map((item) => CartItemTab(item: item)).toList(),
        ),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          child: BlocBuilder<CartBloc, CartState>(
            builder: (context, state) {
              return Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Tax: £${state.tax.toStringAsFixed(2)}", style: const TextStyle(fontSize: 16)),
                  Text("Total (Incl Tax): £${state.total.toStringAsFixed(2)}", style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}