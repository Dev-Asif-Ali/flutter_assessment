


import '../data/db_helper/db_helper.dart';
import '../models/menu_item_model.dart';
import '../models/order_item_model.dart';
import '../models/payment_model.dart';

class OrdersRepository {
  final db = DatabaseHelper.instance;
  Future<List<OrderItemModel>> fetchOrders() => db.getOrders();
  Future<List<PaymentModel>> fetchPayments(int id) => db.getPayments(id);
  Future<MenuItemModel?> menu(int id) => db.getMenuItem(id);
}