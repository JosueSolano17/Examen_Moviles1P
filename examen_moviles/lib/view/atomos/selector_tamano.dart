import 'package:flutter/material.dart';

class SelectorTamano extends StatelessWidget {
  final String value;
  final Function(String?) onChanged;

  const SelectorTamano({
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
        labelText: 'Tamaño',
      ),
      items: const [
        DropdownMenuItem(
          value: 'Pequeño',
          child: Text('Pequeño + \$0.00'),
        ),
        DropdownMenuItem(
          value: 'Mediano',
          child: Text('Mediano + \$0.50'),
        ),
        DropdownMenuItem(
          value: 'Grande',
          child: Text('Grande + \$1.00'),
        ),
      ],
      onChanged: onChanged,
    );
  }
}