class PedidoCafeModelo {
  final String cliente;
  final String producto;
  final String tamano;
  final int cantidad;
  final double subtotal;
  final double iva;
  final double total;

  const PedidoCafeModelo({
    required this.cliente,
    required this.producto,
    required this.tamano,
    required this.cantidad,
    required this.subtotal,
    required this.iva,
    required this.total,
  });
}