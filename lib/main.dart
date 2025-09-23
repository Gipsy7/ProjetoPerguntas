import 'package:flutter/material.dart';
import './questionario.dart';
import './resultado.dart';

main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp>{
  int _perguntaSelecionada = 0;
  var _pontosTotal = 0;

  void _responder(int pontos){
      setState(() {
      _perguntaSelecionada++;
      _pontosTotal += pontos;
    });
  }

  void _reiniciarQuestionario(){
    setState(() {
      _perguntaSelecionada = 0;
      _pontosTotal = 0;
    });
  }

  bool get temPerguntaSelecionada{
    return _perguntaSelecionada < _perguntas.length;
  }

  final _perguntas = const [
      {
        'texto': 'Qual é a sua cor favorita?',
        'respostas': [{'texto': 'Azul', 'pontos': 10}, {'texto': 'Verde', 'pontos': 20}, {'texto': 'Vermelho', 'pontos': 30}, {'texto': 'Preto', 'pontos': 40}]
      },
      {
        'texto': 'Qual é o seu animal favorito?',
        'respostas': [{'texto': 'Cachorro', 'pontos': 10}, {'texto': 'Gato', 'pontos': 20}, {'texto': 'Pássaro', 'pontos': 30}, {'texto': 'Peixe', 'pontos': 40}]
      },
      {
        'texto': 'Qual é o seu instrutor favorito?',
        'respostas': [{'texto': 'João', 'pontos': 10}, {'texto': 'Maria', 'pontos': 20}, {'texto': 'Pedro', 'pontos': 30}, {'texto': 'Ana', 'pontos': 40}]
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
          body: temPerguntaSelecionada ? Questionario(perguntas: _perguntas, perguntaSelecionada: _perguntaSelecionada, onResponder: _responder) : Resultado(_pontosTotal,onReiniciar: _reiniciarQuestionario,),
      ),
    );
  }

}

class PerguntaApp extends StatefulWidget{

_PerguntaAppState createState(){
 return _PerguntaAppState();
}
  
}