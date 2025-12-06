class PaymentModel {
  final int id;
  final int orderId;
  final String type;
  final double paid;


  PaymentModel({required this.id,required this.orderId,required this.type,required this.paid});


  factory PaymentModel.fromMap(Map<String, dynamic> m) => PaymentModel(
    id: m['id'],
    orderId: m['order_id'],
    type: m['payment_type'],
    paid: (m['total_paid'] as num).toDouble(),
  );
}