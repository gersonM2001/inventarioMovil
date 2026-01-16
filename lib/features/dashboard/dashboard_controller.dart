import 'package:sqflite/sqflite.dart';
import 'package:inventario/core/database/tables.dart';

class DashboardController {
  final Database db;
  static const int pageSize = 10;

  int _currentPage = 0;

  DashboardController(this.db);

  int get currentPage => _currentPage;

  Future<List<Map<String, dynamic>>> obtenerProductos() async {
    final offset = _currentPage * pageSize;

    return await db.query(
      Tables.productos,
      limit: pageSize,
      offset: offset,
      orderBy: ProductoTable.nombreProducto,
    );
  }

  void siguientePagina() {
    _currentPage++;
  }

  void paginaAnterior() {
    if (_currentPage > 0) {
      _currentPage--;
    }
  }

  void reset() {
    _currentPage = 0;
  }
}
