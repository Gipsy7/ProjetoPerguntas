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

    List<String> respostas = perguntas[_perguntaSelecionada]['respostas'] as List<String>;
    List<Widget> widgets = respostas.map((t) => Resposta(t, onSelect: _responder)).toList();

    // for(var textoResp in respostas){
    //   widgets.add(Resposta(textoResp, onSelect: _responder));
    // }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
          ),
          body: Column(
            children: <Widget>[
              Questao(perguntas[_perguntaSelecionada]['texto'] as String),
              ...widgets,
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