import 'package:flutter/material.dart';

import '../../modelo/pedido_cafe_modelo.dart';
import '../moleculas/resumen_nota_venta.dart';

class VistaNotaVentaCafe extends StatelessWidget {
  const VistaNotaVentaCafe({super.key});

  @override
  Widget build(BuildContext context) {
    final pedido =
        ModalRoute.of(context)!.settings.arguments
            as PedidoCafeModelo;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nota de Venta'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: ResumenNotaVenta(
          pedido: pedido,
        ),
      ),
    );
  }
}