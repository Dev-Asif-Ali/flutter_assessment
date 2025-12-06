import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../../models/menu_item_model.dart';
import '../../models/order_item_model.dart';
import '../../models/payment_model.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();
  DatabaseHelper._internal();
  Database? _db;

  Future<Database> get db async {
    if (_db != null) return _db!;
    _db = await _init();
    return _db!;
  }

  Future<Database> _init() async {
    final path = join(await getDatabasesPath(), "assessment.db");

    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // -------------------------
        // MENU TABLE
        // -------------------------
        await db.execute("""
        CREATE TABLE menu (
          id INTEGER PRIMARY KEY,
          item_name TEXT NOT NULL,
          size TEXT NOT NULL,
          price REAL NOT NULL
        )
        """);

        // -------------------------
        // ORDERS TABLE
        // Includes item_name to avoid null issues
        // -------------------------
        await db.execute("""
        CREATE TABLE orders (
          id INTEGER PRIMARY KEY,
          order_id INTEGER NOT NULL,
          order_date TEXT NOT NULL,
          item_id INTEGER NOT NULL,
          item_name TEXT NOT NULL,
          size TEXT NOT NULL,
          price REAL NOT NULL,
          qty INTEGER NOT NULL,
          total REAL NOT NULL
        )
        """);

        // -------------------------
        // PAYMENTS TABLE
        // -------------------------
        await db.execute("""
        CREATE TABLE payments (
          id INTEGER PRIMARY KEY,
          order_id INTEGER NOT NULL,
          total_paid REAL NOT NULL,
          payment_type TEXT NOT NULL
        )
        """);

        // ---------------------------------------------------
        // SAMPLE DATA (Clean, realistic, JOIN-safe)
        // ---------------------------------------------------

        // Menu items
        await db.insert("menu", {
          "id": 1,
          "item_name": "Coffee",
          "size": "Small",
          "price": 1.50
        });

        await db.insert("menu", {
          "id": 2,
          "item_name": "Coffee",
          "size": "Large",
          "price": 2.50
        });

        await db.insert("menu", {
          "id": 3,
          "item_name": "Sandwich",
          "size": "Standard",
          "price": 3.75
        });

        // Order #10
        await db.insert("orders", {
          "id": 1,
          "order_id": 10,
          "order_date": "01 Oct",
          "item_id": 3,
          "item_name": "Sandwich",
          "size": "Standard",
          "price": 3.75,
          "qty": 2,
          "total": 7.50,
        });

        await db.insert("orders", {
          "id": 2,
          "order_id": 10,
          "order_date": "01 Oct",
          "item_id": 1,
          "item_name": "Coffee",
          "size": "Small",
          "price": 1.50,
          "qty": 1,
          "total": 1.50,
        });

        // Payment for Order #10
        await db.insert("payments", {
          "id": 1,
          "order_id": 10,
          "total_paid": 9.00,
          "payment_type": "Card",
        });
      },
    );
  }

  // ------------------------
  // FETCH ORDERS
  // ------------------------
  Future<List<OrderItemModel>> getOrders() async {
    final data = await (await db).query("orders");
    return data.map((e) => OrderItemModel.fromMap(e)).toList();
  }

  // ------------------------
  // FETCH PAYMENT FOR ORDER
  // ------------------------
  Future<List<PaymentModel>> getPayments(int orderId) async {
    final data = await (await db)
        .query("payments", where: "order_id=?", whereArgs: [orderId]);
    return data.map((e) => PaymentModel.fromMap(e)).toList();
  }

  // ------------------------
  // FETCH MENU ITEM
  // ------------------------
  Future<MenuItemModel?> getMenuItem(int id) async {
    final data =
    await (await db).query("menu", where: "id=?", whereArgs: [id]);
    if (data.isEmpty) return null;
    return MenuItemModel.fromMap(data.first);
  }
}
