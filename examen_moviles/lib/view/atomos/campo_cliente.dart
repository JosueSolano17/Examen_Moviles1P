import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CampoCliente extends StatelessWidget {
  final TextEditingController controller;

  const CampoCliente({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,

      inputFormatters: [
        FilteringTextInputFormatter.allow(
          RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚñÑ\s]'),
        ),
      ],

      decoration: const InputDecoration(
        labelText: 'Nombre del cliente',
        border: OutlineInputBorder(),
      ),
    );
  }
}