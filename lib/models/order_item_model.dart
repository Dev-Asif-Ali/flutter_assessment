class OrderItemModel {
  final int id;
  final String orderDate;
  final String itemName;
  final int orderId;
  final int itemId;
  final String size;
  final double price;
  final int qty;
  final double total;


  OrderItemModel({required this.itemName, required this.id,required this.orderDate,required this.orderId,required this.itemId,required this.size,required this.price,required this.qty,required this.total});


  factory OrderItemModel.fromMap(Map<String, dynamic> m) => OrderItemModel(
    id: m['id'],
    itemName: m["item_name"] ?? "Unknown Item",
    orderDate: m['order_date'],
    orderId: m['order_id'],
    itemId: m['item_id'],
    size: m['size'] ?? '',
    price: (m['price'] as num).toDouble(),
    qty: m['qty'],
    total: (m['total'] as num).toDouble(),
  );
}