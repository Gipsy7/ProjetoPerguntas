# Projeto Perguntas

Quiz em Flutter: o usuário responde a uma sequência de perguntas, cada resposta vale pontos e no fim aparece o resultado, com a opção de recomeçar.

> Projeto de estudo (setembro/2025), meu primeiro app Flutter, feito para praticar widgets, estado e composição de componentes.

## Funcionalidades

- Perguntas com quatro respostas cada, definidas como lista de mapas (`texto` + `pontos`)
- Soma da pontuação a cada resposta
- Tela de resultado com mensagem conforme a pontuação
- Botão para reiniciar o quiz

## Estrutura

```
lib/
├── main.dart          Estado do quiz (pergunta atual e pontuação)
├── questionario.dart  Exibe a pergunta e as respostas
├── questao.dart       Texto da pergunta
├── resposta.dart      Botão de resposta
└── resultado.dart     Resultado final e reinício
```

## Tecnologias

- Flutter (Dart 3.9), sem pacotes externos

## Como executar

```bash
flutter pub get
flutter run
```

---

Feito por **Mikael Francisco** · [Portfólio](https://mikaelfrancisco.vercel.app) · [LinkedIn](https://www.linkedin.com/in/mikael-francisco-a4300b180)
