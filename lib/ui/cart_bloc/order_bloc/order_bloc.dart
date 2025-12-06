import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../models/order_item_model.dart';
import '../../../repositories/order_repo.dart';
import 'order_event.dart';
import 'order_state.dart';

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  final OrdersRepository repo;
  OrdersBloc(this.repo) : super(OrdersInitial()) {
    on<LoadOrdersEvent>((event, emit) async {
      emit(OrdersLoading());
      // try {
        final items = await repo.fetchOrders();
        print('this is the items: $items');
        final Map<int, List<OrderItemModel>> grouped = {};
        for (var it in items) {
          grouped.putIfAbsent(it.orderId, () => []).add(it);
        }
        emit(OrdersLoaded(grouped));
      // } catch (e) {
      //   emit(OrdersError(e.toString()));
      // }
    });
  }
}