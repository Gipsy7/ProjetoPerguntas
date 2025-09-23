import 'package:flutter/material.dart';
import './questao.dart';
import 'package:projeto_perguntas/resposta.dart';
import 'package:projeto_perguntas/resultado.dart';

class Questionario extends StatelessWidget {
  final List<Map<String, Object>> perguntas;
  final int perguntaSelecionada;
  final void Function(int) onResponder;
  final bool temPerguntaSelecionada;

  Questionario({required this.perguntas, required this.perguntaSelecionada, required this.onResponder})
      : temPerguntaSelecionada = perguntaSelecionada < perguntas.length;



  @override
  Widget build(BuildContext context) {

      List<Map<String, Object>> respostas = temPerguntaSelecionada ? perguntas[perguntaSelecionada]['respostas'] as List<Map<String, Object>> : [];
      List<Widget> widgets = respostas.map((resp) => Resposta(resp['texto'] as String, onSelect: () => onResponder(resp['pontos'] as int))).toList();

    return Column(
            children: <Widget>[
              Questao(perguntas[perguntaSelecionada]['texto'] as String),
              ...widgets,
            ],
          );
  }
}