import 'package:flutter/material.dart';
import 'package:inventario/features/history/history_controller.dart';
import 'package:inventario/core/database/database_helper.dart';

class HistoryPage extends StatelessWidget {
  HistoryPage({super.key});
   final DatabaseHelper _dbHelper = DatabaseHelper();

  @override
  Widget build(BuildContext context) {
    return Obtener(dbHelper: _dbHelper);
  }
}

class Obtener extends StatelessWidget {
  final DatabaseHelper dbHelper;

  const Obtener({super.key, required this.dbHelper});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.all(10),
      child: Center(
        child: ElevatedButton.icon(
          icon: const Icon(Icons.usb),
          label: const Text("Obtener Productos de la PC"),
          onPressed: () async {
            try {
              final db = await dbHelper.database;
              final controller = HistoryController(db);

              await controller.obtenerEInsertarProductos();

              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text("✅ Productos sincronizados correctamente"),
                ),
              );
            } catch (e) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(e.toString()),
                  backgroundColor: Colors.red,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}
