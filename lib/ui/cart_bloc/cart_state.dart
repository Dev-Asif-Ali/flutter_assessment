import '../../models/cart_item_model.dart';

class CartState {
  final List<CartItemModel> items;
  CartState(this.items);
  double get subtotal => items.fold(0.0, (s, it) => s + it.total);
  double get tax => items.fold(0.0, (s, it) => s + it.tax);
  double get total => subtotal;
}