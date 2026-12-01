import 'package:flutter/material.dart';

// campo de texto
class CampoTexto extends StatelessWidget {
  final TextEditingController controller;
  final String texto; // nome do campo
  final IconData icone; // icone do campo
  final bool senha; // esconde o texto

  const CampoTexto({
    super.key,
    required this.controller,
    required this.texto,
    required this.icone,
    this.senha = false,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: senha,
      decoration: InputDecoration(
        labelText: texto,
        prefixIcon: Icon(icone),
        filled: true,
        fillColor: Color.fromRGBO(28, 28, 36, 1),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
