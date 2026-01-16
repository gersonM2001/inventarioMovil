import 'package:flutter/material.dart';
import 'package:inventario/core/database/database_helper.dart';
import 'widgets/cartWidget.dart';
import 'widgets/sectionTitleWidget.dart';
import 'dashboard_controller.dart';
import 'widgets/product_list_widget.dart';

class DashboardPage extends StatefulWidget {
   DashboardPage({super.key});
 final DatabaseHelper _dbHelper = DatabaseHelper();


  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  DashboardController? controller;
  List<Map<String, dynamic>> productos = [];
  bool mostrarProductos = false;


  Future<void> cargarProductos() async {
    final db = await widget._dbHelper.database;
    controller ??= DashboardController(db);

    final data = await controller!.obtenerProductos();

    setState(() {
      productos = data;
      mostrarProductos = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [

        /// TÍTULO DASHBOARD
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
            child: SectionTitle(
              icon: Icons.dashboard,
              title: 'Dashboard',
            ),
          ),
        ),

        SliverPadding(
  padding: const EdgeInsets.symmetric(horizontal: 20),
  sliver: SliverGrid.count(
    crossAxisCount: 2,
    crossAxisSpacing: 16,
    mainAxisSpacing: 16,
    children: [

      /// 🔹 TOTAL ITEMS (CLICKABLE)
      GestureDetector(
        onTap: () async {
          controller?.reset();
          await cargarProductos();
        },
        child: DashboardCard(
          icon: Icons.inventory_2,
          iconColor: Colors.blue,
          title: 'Total Items',
          value: '0',
          subtitle: '0 products',
        ),
      ),

      /// 🔹 NO CLICKABLES
      const DashboardCard(
        icon: Icons.trending_down,
        iconColor: Colors.orange,
        title: 'Poco producto',
        value: '0',
        subtitle: 'Below 10 units',
      ),
      const DashboardCard(
        icon: Icons.schedule,
        iconColor: Colors.amber,
        title: 'Proximos a vencer',
        value: '0',
        subtitle: 'Within 7 days',
      ),
      const DashboardCard(
        icon: Icons.warning,
        iconColor: Colors.red,
        title: 'Vencidos',
        value: '0',
        subtitle: 'Past expiry date',
      ),
    ],
  ),
),


        /// SECCIÓN ALL PRODUCTS
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 30, 20, 10),
            child: SectionTitle(
              icon: Icons.inventory,
              title: 'Todos los productos',
            ),
          ),
        ),

        /// CONTENIDO VACÍO
        SliverToBoxAdapter(
  child: !mostrarProductos
      ? Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(40),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: const [
              Icon(
                Icons.inventory_2_outlined,
                size: 64,
                color: Colors.grey,
              ),
              SizedBox(height: 12),
              Text(
                'No products available',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        )
      : Container(
          margin: const EdgeInsets.symmetric(horizontal: 20),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ProductListWidget(
            productos: productos,
            canGoBack: controller!.currentPage > 0,
            onPrevious: () async {
              controller!.paginaAnterior();
              await cargarProductos();
            },
            onNext: () async {
              controller!.siguientePagina();
              await cargarProductos();
            },
          ),
        ),
),

              ],
    );
  }
}
