import 'package:flutter/material.dart';
import 'package:flutter_assesment/repositories/order_repo.dart';
import 'package:flutter_assesment/ui/cart_bloc/cart_bloc.dart';
import 'package:flutter_assesment/ui/cart_bloc/order_bloc/order_bloc.dart';
import 'package:flutter_assesment/ui/cart_bloc/order_bloc/order_event.dart';
import 'package:flutter_assesment/ui/cart_bloc/order_bloc/order_state.dart';
import 'package:flutter_assesment/ui/cart_bloc/screens/cart_screen.dart';
import 'package:flutter_assesment/ui/cart_bloc/screens/order_details_screen.dart';
import 'package:flutter_assesment/ui/cart_bloc/screens/order_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data/db_helper/db_helper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await DatabaseHelper.instance.db;
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (_) => OrdersBloc(OrdersRepository())..add(LoadOrdersEvent()),
        ),
        BlocProvider(create: (_) => CartBloc()),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: OrdersScreen(),
      ),
    );
  }
}

class OrdersScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Orders (BLoC Version)")),
      body: BlocBuilder<OrdersBloc, OrdersState>(
        builder: (context, state) {
          if (state is OrdersLoading) return Center(child: CircularProgressIndicator());
          if (state is OrdersError) return Center(child: Text(state.error));
          if (state is OrdersLoaded) {
            final ids = state.grouped.keys.toList()..sort();
            return ListView(
              children: ids.map((id) => ListTile(
                title: Text("Order $id"),
                subtitle: Text("Items: ${state.grouped[id]!.length}"),
              )).toList(),
            );
          }
          return SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.shopping_cart),
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_)=> CartScreen())),
      ),
    );
  }
}


