class Tables {
    static const String users = 'users';
    static const String productos = 'productos';
}

class UserTable {
    static const String idUser = 'idUser';
    static const String name = 'name';
    static const String password = 'password';
    static const createTable = '''CREATE TABLE ${Tables.users} (
        $idUser INTEGER PRIMARY KEY AUTOINCREMENT,
        $name TEXT NOT NULL,
        $password TEXT NOT NULL
    )''';
}


class ProductoTable {
    static const String tableName = 'productos';
    static const String idProducto = 'idProducto';
    static const String nombreProducto = 'nombreProducto';
    static const String cantidadExistencia = 'cantidadExistencia';
    static const String precioVenta = 'precioVenta';
    static const String precioCompra = 'precioCompra';
    static const String fechaCompra = 'fechaCompra';
    static const String fechaVencimiento = 'fechaVencimiento';
    static const String codigoBarras = 'codigoBarras';
    static const String idCategoria = 'idCategoria';
    static const String idMarca = 'idMarca';

    static const createTable = '''CREATE TABLE productos (
        $idProducto INTEGER PRIMARY KEY ,
        $nombreProducto TEXT NOT NULL,
        $cantidadExistencia INTEGER NOT NULL,
        $precioVenta REAL NOT NULL,
        $precioCompra REAL NOT NULL,
        $fechaCompra TEXT NOT NULL,
        $fechaVencimiento TEXT NOT NULL,
        $codigoBarras TEXT NOT NULL,
        $idCategoria INTEGER,
        $idMarca INTEGER
    )''';
}


class NuevoProductoTable {
    static const String idProducto = 'idProducto';
    static const String nombreProducto = 'nombreProducto';
    static const String cantidadNueva = 'cantidadNueva';
    static const String precioVenta = 'precioVenta';
    static const String precioCompra = 'precioCompra';
    static const String fechaCompra = 'fechaCompra';
    static const String fechaVencimiento = 'fechaVencimiento';
    static const String codigoBarras = 'codigoBarras';
    static const String idCategoria = 'idCategoria';
    static const String idMarca = 'idMarca';

    static const createTable = '''CREATE TABLE NuevoProductos (
        $idProducto INTEGER PRIMARY KEY ,
        $nombreProducto TEXT NOT NULL,
        $precioVenta REAL NOT NULL,
        $precioCompra REAL NOT NULL,
        $fechaCompra TEXT NOT NULL,
        $fechaVencimiento TEXT NOT NULL,
        $codigoBarras TEXT,
        $idCategoria INTEGER,
        $idMarca INTEGER
    )''';
}