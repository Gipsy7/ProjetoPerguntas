import 'package:flutter/material.dart';
import './questionario.dart';
import './resultado.dart';

main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp>{
  int _perguntaSelecionada = 0;

  void _responder(){
      setState(() {
      _perguntaSelecionada++;
    });
  }

  bool get temPerguntaSelecionada{
    return _perguntaSelecionada < _perguntas.length;
  }

  final _perguntas = const [
      {
        'texto': 'Qual é a sua cor favorita?',
        'respostas': ['Azul', 'Verde', 'Vermelho', 'Preto']
      },
      {
        'texto': 'Qual é o seu animal favorito?',
        'respostas': ['Cachorro', 'Gato', 'Pássaro', 'Peixe']
      },
      {
        'texto': 'Qual é o seu instrutor favorito?',
        'respostas': ['João', 'Maria', 'Pedro', 'Ana']
      }
    ];

  @override
  Widget build(BuildContext context){
    
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
          centerTitle: true,
          backgroundColor: Colors.blue,
          ),
          body: temPerguntaSelecionada ? Questionario(perguntas: _perguntas, perguntaSelecionada: _perguntaSelecionada, onResponder: _responder) : Resultado('Parabéns!'),
      ),
    );
  }

}

class PerguntaApp extends StatefulWidget{

_PerguntaAppState createState(){
 return _PerguntaAppState();
}
  
}