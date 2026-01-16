import 'package:flutter/material.dart';
import 'package:inventario/features/history/history_page.dart';
import 'features/dashboard/dashboard_page.dart';
import 'features/inventory/inventory_page.dart';
void main() {
  runApp( Inventario() );
}

class Inventario extends StatelessWidget {

  @override
  Widget build(BuildContext context) {

    return InventaryAppBar();   
  }

}

class InventaryAppBar extends StatelessWidget {
  const InventaryAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: MaterialApp(
        title: 'Inventario App',
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: const Color.fromARGB(255, 245, 245, 255),
          colorScheme: ColorScheme.fromSeed(seedColor: const Color.fromARGB(255, 0, 0, 0)),
        ),
        home: Scaffold(
          appBar: AppBar(
            title: Text('Inventario'),
            bottom: TabBar(
              tabs: [
                Tab(icon: Icon(Icons.dashboard), text: 'Dashboard'),
                Tab(icon: Icon(Icons.inventory), text: 'Inventario'),
                Tab(icon: Icon(Icons.shopping_cart), text: 'Ventas'),
              ],
              
            ),
            
          ),
           body: TabBarView(
            children: [
              DashboardPage(),
              AddInventoryCard(),
              HistoryPage(),
            ],
      ),
        )
      ),
    );
  }
}