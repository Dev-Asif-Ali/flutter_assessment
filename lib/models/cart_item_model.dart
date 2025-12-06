class CartItemModel {
  final int id;
  final String name;
  final double price;
  int qty;

  CartItemModel({
    required this.id,
    required this.name,
    required this.price,
    this.qty = 1,
  });

  double get total => qty * price;

  double get tax => total * (0.125 / 1.125);
}
