import '../../../models/order_item_model.dart';

abstract class OrdersState {}
class OrdersInitial extends OrdersState {}
class OrdersLoading extends OrdersState {}
class OrdersLoaded extends OrdersState {
  final Map<int, List<OrderItemModel>> grouped;
  OrdersLoaded(this.grouped);
}
class OrdersError extends OrdersState { final String error; OrdersError(this.error); }