class NuevoProducto {
  final int idProducto;
  final String nombreProducto;
  final int idMarca;
  final int idCategoria;
  final int cantidadNueva;
  final double precioCompra;
  final double precioVenta;
  final DateTime fechaCompra;
  final DateTime? fechaVencimiento;
  final String codigoBarras;
  final int cantidad;

  NuevoProducto({
    required this.idProducto,
    required this.nombreProducto,
    required this.idMarca,
    required this.idCategoria,
    required this.cantidadNueva,
    required this.precioCompra,
    required this.precioVenta,
    required this.fechaCompra,
    this.fechaVencimiento,
    required this.codigoBarras,
    required this.cantidad,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': idProducto,
      'nombre': nombreProducto,
      'marca': idMarca,
      'categoria': idCategoria,
      'cantidad': cantidadNueva,
      'precio_compra': precioCompra,
      'precio_venta': precioVenta,
      'fecha_compra': fechaCompra.millisecondsSinceEpoch,
      'fecha_vencimiento': fechaVencimiento?.millisecondsSinceEpoch,
      'codigo_barras': codigoBarras,
    };
  }
}

class Product {
  final String nombreProducto;


  Product({
  
    required this.nombreProducto,

  });

  factory Product.fromMap(Map<String, dynamic> map) {
    return Product(
 
      nombreProducto: map['nombreProducto'],
    );

  }
}