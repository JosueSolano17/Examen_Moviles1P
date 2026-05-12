import 'package:flutter/material.dart';

import '../../modelo/pedido_cafe_modelo.dart';

class ResumenNotaVenta extends StatelessWidget {
  final PedidoCafeModelo pedido;

  const ResumenNotaVenta({
    super.key,
    required this.pedido,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Cliente: ${pedido.cliente}'),
            Text('Producto: ${pedido.producto}'),
            Text('Tamaño: ${pedido.tamano}'),
            Text('Cantidad: ${pedido.cantidad}'),

            const Divider(),

            Text('Subtotal: \$${pedido.subtotal.toStringAsFixed(2)}'),
            Text('IVA: \$${pedido.iva.toStringAsFixed(2)}'),

            const SizedBox(height: 10),

            Text(
              'TOTAL: \$${pedido.total.toStringAsFixed(2)}',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}