import 'package:flutter/material.dart';

class CampoCantidad extends StatelessWidget {
  final TextEditingController controller;

  const CampoCantidad({
    super.key,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(
        labelText: 'Cantidad',
      ),
    );
  }
}