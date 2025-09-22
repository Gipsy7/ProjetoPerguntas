import 'package:flutter/material.dart';
import 'package:projeto_perguntas/resposta.dart';
import './questao.dart';

main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp>{
  int _perguntaSelecionada = 0;

  void _responder(){
    setState(() {
      _perguntaSelecionada++;
    });
    print(_perguntaSelecionada);
  }

  @override
  Widget build(BuildContext context){
    final List<Map<String, Object>> perguntas = [
      {
        'texto': 'Qual é a sua cor favorita?',
        'respostas': ['Azul', 'Verde', 'Vermelho']
      },
      {
        'texto': 'Qual é o seu animal favorito?',
        'respostas': ['Cachorro', 'Gato', 'Pássaro']
      },
      {
        'texto': 'Qual é o seu instrutor favorito?',
        'respostas': ['João', 'Maria', 'Pedro']
      }
    ];

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
          ),
          body: Column(
            children: <Widget>[
              Questao(perguntas[_perguntaSelecionada]),
              Resposta('Resposta 1', onSelect: _responder),
              Resposta('Resposta 2', onSelect: _responder),
              Resposta('Resposta 3', onSelect: _responder),
            ],
          ),
      ),
    );
  }

}

class PerguntaApp extends StatefulWidget{

_PerguntaAppState createState(){
 return _PerguntaAppState();
}
  
}