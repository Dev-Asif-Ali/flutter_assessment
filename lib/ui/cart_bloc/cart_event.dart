abstract class CartEvent {}

class AddItem extends CartEvent {
  final int id;
  final String name;
  final double price;

  AddItem(this.id, this.name, this.price);
}

class RemoveOne extends CartEvent {
  final int id;

  RemoveOne(this.id);
}

class ClearCart extends CartEvent {}
