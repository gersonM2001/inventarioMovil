import 'package:flutter/material.dart';
import 'package:inventario/core/database/tables.dart';

class ProductListWidget extends StatelessWidget {
  final List<Map<String, dynamic>> productos;
  final VoidCallback onNext;
  final VoidCallback onPrevious;
  final bool canGoBack;

  const ProductListWidget({
    super.key,
    required this.productos,
    required this.onNext,
    required this.onPrevious,
    required this.canGoBack,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ...productos.map(
          (p) => ListTile(
            leading: const Icon(Icons.inventory_2),
            title: Text(p[ProductoTable.nombreProducto]),
            subtitle: Text(
              'Stock: ${p[ProductoTable.cantidadExistencia]}',
            ),
            trailing: Text(
              '\$${p[ProductoTable.precioVenta]}',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.arrow_back_ios),
              onPressed: canGoBack ? onPrevious : null,
            ),
            IconButton(
              icon: const Icon(Icons.arrow_forward_ios),
              onPressed: productos.length == 10 ? onNext : null,
            ),
          ],
        ),
      ],
    );
  }
}
