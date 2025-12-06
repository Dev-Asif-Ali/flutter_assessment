// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import '../order_bloc/order_bloc.dart';
// import '../order_bloc/order_state.dart';
// import 'cart_screen.dart';
// import 'order_details_screen.dart';
//
//
// class OrdersScreen extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Orders List"), leading: IconButton(onPressed: (){
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) =>
//                             OrderDetailsScreen(orderId: id, items: items),
//                       ),
//                     );
//       },),),
//       body: BlocBuilder<OrdersBloc, OrdersState>(
//         builder: (context, state) {
//           if (state is OrdersLoading) return Center(child: CircularProgressIndicator());
//           if (state is OrdersError) return Center(child: Text(state.error));
//           if (state is OrdersLoaded) {
//             final ids = state.grouped.keys.toList()..sort();
//             return ListView(
//               children: ids.map((id) => ListTile(
//                 title: Text("Order $id"),
//                 subtitle: Text("Items: ${state.grouped[id]!.length}"),
//               )).toList(),
//             );
//           }
//           return SizedBox();
//         },
//       ),
//       floatingActionButton: FloatingActionButton(
//         child: Icon(Icons.shopping_cart),
//         onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_)=> CartScreen())),
//       ),
//     );
//   }
// }