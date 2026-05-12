import '../modelo/pedido_cafe_modelo.dart';

class CafeControlador {
  String? validarCliente(String valor) {
    if (valor.trim().isEmpty) {
      return 'Ingrese el nombre del cliente';
    }
    return null;
  }

  String? validarCantidad(String valor) {
    if (valor.trim().isEmpty) {
      return 'Ingrese la cantidad';
    }

    final cantidad = int.tryParse(valor);

    if (cantidad == null) {
      return 'Cantidad inválida';
    }

    if (cantidad <= 0) {
      return 'La cantidad debe ser mayor a 0';
    }
    return null;
  }

  PedidoCafeModelo procesarPedido({
    required String cliente,
    required String producto,
    required String tamano,
    required int cantidad,
  }) {
    double precioBase = 0;

    switch (producto) {
      case 'Café':
        precioBase = 1.50;
        break;

      case 'Capuchino':
        precioBase = 2.50;
        break;

      case 'Chocolate':
        precioBase = 2.00;
        break;
    }

    double adicionalTamano = 0;

    switch (tamano) {
      case 'Mediano':
        adicionalTamano = 0.50;
        break;

      case 'Grande':
        adicionalTamano = 1.00;
        break;
    }

    final precioFinal = precioBase + adicionalTamano;

    final subtotal = precioFinal * cantidad;

    final iva = subtotal * 0.15;

    final total = subtotal + iva;

    return PedidoCafeModelo(
      cliente: cliente,
      producto: producto,
      tamano: tamano,
      cantidad: cantidad,
      subtotal: subtotal,
      iva: iva,
      total: total,
    );
  }
}