import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int pontos;
  final void Function()? onReiniciar;

  Resultado(this.pontos, {this.onReiniciar});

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
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Center(child: Text(texto, style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),),
        ElevatedButton(
          onPressed: onReiniciar,
          style: ElevatedButton.styleFrom(textStyle: TextStyle(color: Colors.white, fontSize: 20),
            foregroundColor: Colors.white,
            backgroundColor: Colors.blue,),  
          child: Text('Reiniciar'),
        ),
      ],
    );
  }
}