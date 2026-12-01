import 'package:flutter/material.dart';

// carregando
class Carregando extends StatelessWidget {
  const Carregando({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(child: CircularProgressIndicator(color: Color.fromRGBO(139, 92, 246, 1)));
  }
}
