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
        'respostas': [{'texto': 'Azul', 'nota': 10}, {'texto': 'Verde', 'nota': 20}, {'texto': 'Vermelho', 'nota': 30}, {'texto': 'Preto', 'nota': 40}]
      },
      {
        'texto': 'Qual é o seu animal favorito?',
        'respostas': [{'texto': 'Cachorro', 'nota': 10}, {'texto': 'Gato', 'nota': 20}, {'texto': 'Pássaro', 'nota': 30}, {'texto': 'Peixe', 'nota': 40}]
      },
      {
        'texto': 'Qual é o seu instrutor favorito?',
        'respostas': [{'texto': 'João', 'nota': 10}, {'texto': 'Maria', 'nota': 20}, {'texto': 'Pedro', 'nota': 30}, {'texto': 'Ana', 'nota': 40}]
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