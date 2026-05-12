import 'package:flutter/material.dart';

import '../../controlador/cafe_controlador.dart';
import '../moleculas/formulario_pedido_cafe.dart';

class VistaCafe extends StatefulWidget {
  const VistaCafe({super.key});

  @override
  State<VistaCafe> createState() => _VistaCafeState();
}

class _VistaCafeState extends State<VistaCafe> {
  final CafeControlador _controlador = CafeControlador();

  final TextEditingController _clienteController = TextEditingController();

  final TextEditingController _cantidadController = TextEditingController();

  String _producto = 'Café';
  String _tamano = 'Pequeño';

  @override
  void dispose() {
    _clienteController.dispose();
    _cantidadController.dispose();
    super.dispose();
  }

  void _procesarPedido() {
    final errorCliente = _controlador.validarCliente(_clienteController.text);

    if (errorCliente != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorCliente)));
      return;
    }

    final errorCantidad = _controlador.validarCantidad(
      _cantidadController.text,
    );

    if (errorCantidad != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(errorCantidad)));
      return;
    }

    final pedido = _controlador.procesarPedido(
      cliente: _clienteController.text,
      producto: _producto,
      tamano: _tamano,
      cantidad: int.parse(_cantidadController.text),
    );

    Navigator.pushNamed(context, '/notaVentaCafe', arguments: pedido);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cafetería')),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Icon(Icons.coffee, size: 70, color: Colors.brown.shade700),

                const SizedBox(height: 15),

                Text(
                  'Cafetería ESPE',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.brown.shade800,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  'Realice su pedido',
                  style: TextStyle(fontSize: 16, color: Colors.brown.shade500),
                ),

                const SizedBox(height: 25),

                FormularioPedidoCafe(
                  clienteController: _clienteController,
                  cantidadController: _cantidadController,
                  producto: _producto,
                  tamano: _tamano,
                  onProductoChanged: (value) {
                    setState(() {
                      _producto = value!;
                    });
                  },
                  onTamanoChanged: (value) {
                    setState(() {
                      _tamano = value!;
                    });
                  },
                  onProcesar: _procesarPedido,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
