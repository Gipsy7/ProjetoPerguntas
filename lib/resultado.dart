import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int pontos;

  Resultado(this.pontos);

  String get texto {
    if (pontos <= 30) {
      return 'Até que foi bem!';
    } else if (pontos <= 40) {
      return 'Bacana!!';
    } else if (pontos <= 60) {
      return 'Supimpa!!!';
    } else {
      return 'Você é o deus dos pontos!!!';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Center(child: Text(texto, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),);
  }
}