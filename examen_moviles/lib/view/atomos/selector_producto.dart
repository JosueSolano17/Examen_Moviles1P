import 'package:flutter/material.dart';

class SelectorProducto extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  const SelectorProducto({
    super.key,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField<String>(
      value: value,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Producto',
      ),
      items: const [
        DropdownMenuItem(
          value: 'Café',
          child: Text('Café - \$1.50'),
        ),
        DropdownMenuItem(
          value: 'Capuchino',
          child: Text('Capuchino - \$2.50'),
        ),
        DropdownMenuItem(
          value: 'Chocolate',
          child: Text('Chocolate - \$2.00'),
        ),
      ],
      onChanged: onChanged,
    );
  }
}