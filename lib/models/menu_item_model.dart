class MenuItemModel {
  final int id;
  final String name;
  final String sizes; // e.g. "Small,Large"
  final String prices; // e.g. "1.5,2.5"


  MenuItemModel({required this.id, required this.name, required this.sizes, required this.prices});


  factory MenuItemModel.fromMap(Map<String, dynamic> m) => MenuItemModel(
    id: m['id'],
    name: m['item_name'],
    sizes: m['size'] ?? '',
    prices: m['price'] ?? '',
  );
}