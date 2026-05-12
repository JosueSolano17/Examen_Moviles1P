import 'package:flutter/material.dart';

import '../atomos/boton_principal.dart';
import '../atomos/campo_cantidad.dart';
import '../atomos/campo_cliente.dart';
import '../atomos/selector_producto.dart';
import '../atomos/selector_tamano.dart';

class FormularioPedidoCafe extends StatelessWidget {
  final TextEditingController clienteController;
  final TextEditingController cantidadController;

  final String producto;
  final String tamano;

  final Function(String?) onProductoChanged;
  final Function(String?) onTamanoChanged;

  final VoidCallback onProcesar;

  const FormularioPedidoCafe({
    super.key,
    required this.clienteController,
    required this.cantidadController,
    required this.producto,
    required this.tamano,
    required this.onProductoChanged,
    required this.onTamanoChanged,
    required this.onProcesar,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CampoCliente(controller: clienteController),

        const SizedBox(height: 15),

        SelectorProducto(
          value: producto,
          onChanged: onProductoChanged,
        ),

        const SizedBox(height: 15),

        SelectorTamano(
          value: tamano,
          onChanged: onTamanoChanged,
        ),

        const SizedBox(height: 15),

        CampoCantidad(controller: cantidadController),

        const SizedBox(height: 20),

        BotonPrincipal(
          texto: 'Generar nota',
          onPressed: onProcesar,
        ),
      ],
    );
  }
}