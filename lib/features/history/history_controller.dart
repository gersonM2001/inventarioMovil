import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;
import 'package:sqflite/sqflite.dart';

class HistoryController {
  final Database db;

  HistoryController(this.db);

  Future<void> obtenerEInsertarProductos() async {
    final productos = await _obtenerProductosDesdePC();

    final batch = db.batch();

    for (final producto in productos) {
      batch.insert(
        'productos',
        producto,
        conflictAlgorithm: ConflictAlgorithm.replace,
      );
    }

    await batch.commit(noResult: true);
  }

  Future<List<Map<String, dynamic>>> _obtenerProductosDesdePC() async {
    try {
      final uri = Uri.parse("http://192.168.101.79:5000/api/productos");

      final response =
          await http.get(uri).timeout(const Duration(seconds: 5));

      if (response.statusCode != 200) {
        throw Exception("Error al obtener productos");
      }

      final List data = json.decode(response.body);

      return data.map<Map<String, dynamic>>((json) {
        return {
          'idProducto': json['idProducto'],
          'nombreProducto': json['nombreProducto'],
          'idMarca': json['idMarca'],
          'idCategoria': json['idCategoria'],
          'cantidadExistencia': json['cantidadExistencia'],
          'precioCompra': json['precioCompra'],
          'precioVenta': json['precioVenta'],
          'fechaCompra': _parseFecha(json['fechaCompra']).millisecondsSinceEpoch,
          'fechaVencimiento':
              _parseFecha(json['fechaVencimiento']).millisecondsSinceEpoch,
          'codigoBarras': json['codigoBarras'],
        };
      }).toList();
    } on SocketException {
      throw Exception("📵 Móvil no conectado a la PC");
    } on TimeoutException {
      throw Exception("⏱ Tiempo de espera agotado");
    }
  }

  DateTime _parseFecha(String fecha) {
    final parts = fecha.split('/');
    return DateTime(
      2000 + int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );
  }
}
