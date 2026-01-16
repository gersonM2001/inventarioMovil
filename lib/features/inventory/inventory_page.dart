import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:inventario/core/utils/validators.dart';
import 'package:inventario/features/inventory/models/product.dart';
import 'widgets/add.dart';
import 'inventory_controller.dart';

class AddInventoryCard extends StatefulWidget {
  const AddInventoryCard({super.key});

  @override
  State<AddInventoryCard> createState() => _AddInventoryCardState();
}

class _AddInventoryCardState extends State<AddInventoryCard> {
  final _formKey = GlobalKey<FormState>();
  Product? productoSeleccionado;
  //final nameCtrl = TextEditingController();
  final purchasePriceCtrl = TextEditingController();
  final salePriceCtrl = TextEditingController();
  final qtyCtrl = TextEditingController();
  final barcodeCtrl = TextEditingController();
  final expirationCtrl = TextEditingController();

  final InventoryRepository repo = InventoryRepository();



@override
Widget build(BuildContext context) {   
  return SingleChildScrollView(
    child: Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),

            AutocompleteInput(label: 'Producto', 
           // controller: nameCtrl,
            onSelected: (producto) {
              productoSeleccionado = producto;
            },
            ),
            const SizedBox(height: 16),

            CustomInput(
              hint: String.fromCharCode( 0x24 ), // Dollar sign
              label: 'Precio de compra',
              controller: purchasePriceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: Validators.decimal,
            ),

            const SizedBox(height: 16),

            CustomInput(
              label: 'Precio de venta',
              hint: String.fromCharCode( 0x24 ), // Dollar sign
              controller: salePriceCtrl,
              keyboardType:
                  const TextInputType.numberWithOptions(decimal: true),
              validator: Validators.decimal,
            ),

            const SizedBox(height: 16),

            CustomInput (

              label: 'Cantidad',
              hint: String.fromCharCode(  0x23 ), // Number sign
              controller: qtyCtrl,
              keyboardType: TextInputType.number,
              validator: Validators.onlyNumbers,
            ),



            CustomInput(
              label: 'Fecha de vencimiento (opcional)',
              hint: String.fromCharCode(  0x1F4C5 ), // Calendar emoji
              controller: expirationCtrl,
              readOnly: true,
              validator: Validators.date,
              onTap: () => _pickDate(context, expirationCtrl),
            ),

            const SizedBox(height: 16),

            

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: (){
                  if (_formKey.currentState!.validate()) {
                    if (productoSeleccionado == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Por favor, seleccione un producto válido.'),
                        ),
                      );
                      return;
                    }

                    final nuevoProducto = NuevoProducto(
                      idProducto: productoSeleccionado!.idProducto,
                      nombreProducto: productoSeleccionado!.nombreProducto,
                      idMarca: productoSeleccionado!.idMarca,
                      idCategoria: productoSeleccionado!.idCategoria,
                      cantidadNueva: int.tryParse(qtyCtrl.text) ?? 0,
                      precioCompra: double.tryParse(purchasePriceCtrl.text) ?? 0,
                      precioVenta: double.tryParse(salePriceCtrl.text) ?? 0,
                      fechaCompra: DateTime.now(),
                      fechaVencimiento: _parseDate(expirationCtrl.text),
                      codigoBarras: barcodeCtrl.text,
                      cantidad: int.tryParse(qtyCtrl.text) ?? 0,
                    );

                    repo.guardarOActualizar(nuevoProducto);
                  }
                },
                child: const Text('Add to Inventory'),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

}

class AutocompleteInput extends StatelessWidget {
  final String label;
  //final TextEditingController controller;
  final void Function(Product) onSelected;
  const AutocompleteInput({
    super.key,
    required this.label,
   // required this.controller,
    required this.onSelected,
  });
  
  get repo => InventoryRepository();

  @override
  Widget build(BuildContext context) {
    return Autocomplete<Product>(
      optionsBuilder: (value) async {
        if (value.text.isEmpty) return const Iterable<Product>.empty();
        return await repo.getProductSuggestions(value.text);
      },

      displayStringForOption: (p) => p.nombreProducto,

      onSelected: (producto) {
        //controller.text = producto.nombreProducto;
        onSelected(producto); // 🔥 EMITE AL PADRE
      },

      fieldViewBuilder: (context, nameCtrl, focusNode, _) {
        return TextField(
          controller: nameCtrl,
          focusNode: focusNode,
          decoration: const InputDecoration(
            labelText: 'Producto',
          ),
        );
      },
    );
  }
}

DateTime? _parseDate(String text) {
  if (text.isEmpty) return null;

  final parts = text.split('/');
  if (parts.length != 3) return null;

  final day = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);

  if (day == null || month == null || year == null) return null;

  return DateTime(year, month, day);
}


Future<void> _pickDate(
  BuildContext context,
  TextEditingController controller,
) async {
  final DateTime? date = await showDatePicker(
    context: context,
    initialDate: DateTime.now(),
    firstDate: DateTime(2020),
    lastDate: DateTime(2100),
  );

  if (date != null) {
    controller.text =
        '${date.day.toString().padLeft(2, '0')}/'
        '${date.month.toString().padLeft(2, '0')}/'
        '${date.year}';
  }
}





BoxDecoration _cardDecoration() => BoxDecoration(
  color: Colors.white,
  borderRadius: BorderRadius.circular(30),
  boxShadow: const [
    BoxShadow(
      color: Colors.grey,
      blurRadius: 6,
      offset: Offset(0, 3),
    ),
  ],
);
