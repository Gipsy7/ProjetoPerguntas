import 'package:flutter/material.dart';
import 'package:projeto_perguntas/resposta.dart';
import './questao.dart';

main() => runApp(PerguntaApp());

class _PerguntaAppState extends State<PerguntaApp>{
  int _perguntaSelecionada = 0;

  void _responder(){
    if(temPerguntaSelecionada){
      setState(() {
      _perguntaSelecionada++;
    });
    }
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

  bool get temPerguntaSelecionada{
    return _perguntaSelecionada < _perguntas.length;
  }


  @override
  Widget build(BuildContext context){
    
    List<String> respostas = temPerguntaSelecionada ? _perguntas[_perguntaSelecionada]['respostas'] as List<String> : [];
    List<Widget> widgets = respostas.map((t) => Resposta(t, onSelect: _responder)).toList();

    // for(var textoResp in respostas){
    //   widgets.add(Resposta(textoResp, onSelect: _responder));
    // }

    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text('Perguntas'),
          ),
          body: temPerguntaSelecionada ? Column(
            children: <Widget>[
              Questao(_perguntas[_perguntaSelecionada]['texto'] as String),
              ...widgets,
            ],
          ) : Center(child: Text('Parabéns!', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),),),
      ),
    );
  }

}

class PerguntaApp extends StatefulWidget{

_PerguntaAppState createState(){
 return _PerguntaAppState();
}
  
}