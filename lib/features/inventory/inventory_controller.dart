import 'package:inventario/core/database/database_helper.dart';
import 'package:inventario/features/inventory/models/product.dart';

class InventoryRepository {
 final DatabaseHelper _dbHelper = DatabaseHelper();

Future<List<Product>> getProductSuggestions(String query) async {
  final db = await _dbHelper.database;

  final result = await db.query(
    'productos',
    where: 'nombreProducto LIKE ?',
    whereArgs: ['%$query%'],
    limit: 10,
  );

  return result.map((e) => Product.fromMap(e)).toList();
}


  Future<bool> existeEnProductos(int idProducto) async {
    final db = await _dbHelper.database;
    final res = await db.query(
      'productos',
      where: 'idProducto = ?',
      whereArgs: [idProducto],
      limit: 1,
    );

    return res.isNotEmpty;
  }

Future<void> guardarOActualizar(NuevoProducto producto) async {
  final db = await _dbHelper.database;

  final exists = await existeEnProductos(producto.idProducto);

  if (exists) {
    await db.update(
      'productos',
      producto.toMap(),
      where: 'idProducto = ?',
      whereArgs: [producto.idProducto],
    );
  } else {
    await db.insert(
      'productos',
      producto.toMap(),
    );
  }

}

}