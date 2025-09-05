import 'package:flutter/material.dart';
import 'Classes/Pergunta.dart';
void main() => runApp(const QuizApp());


class QuizApp extends StatelessWidget {
  const QuizApp ({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner:  false,
      title: 'Quiz Flutter - Aula 03',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const PaginaQuiz(),
    ); // MaterialApp
  }
}

const List<Pergunta> perguntas = [
  Pergunta(
    enunciado: 'Qual é a capital do Brasil?' , 
    alternativa: ['São Paulo','Brasilia','Rio De Janeiro','Salvador'] ,
    correta: 1,
  ),
  Pergunta(
    enunciado: 'Quanto é 7 x 8?' , 
    alternativa: ['48','54','56','64'] ,
    correta: 2,
  ),
  Pergunta(
    enunciado: 'Qual o melhor time do Brasil' , 
    alternativa: ['São Paulo','Santos','Corithians','Palmeiras'] ,
    correta: 2,
  ),
  Pergunta(
    enunciado: 'Qual é a a resposta da vida?' , 
    alternativa: ['*','0','6','7'] ,
    correta: 4,
  ),
];

 class PaginaQuiz extends StatefulWidget{
   const PaginaQuiz({super.key});

   @override   
   State<PaginaQuiz> createState() => _PaginaQuizState();
 }

 class _PaginaQuizState extends State<PaginaQuiz> {
    int indice = 0;
    int pontuacao = 0;
    int? selecionada;
    bool respondeu = false;

    void selecionarAlternativa(int 1) {
      if (respondeu) return;
      setState(() {
         selecionada = int;
         respondeu = true;
         if(i == perguntas[indice].correta) pontuacao++;
      });
    }

    void proximaPergunta() {
  if (!respondeu) return;
  if (indice < perguntas.length - 1) {
    setState(() {
      indice++;
      selecionada = null;
      respondeu = false;
    });
  } else {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaginaResultado(
          pontuacao: pontuacao,
          total: perguntas.length,
          reiniciar: reiniciarQuiz,
        ), // PaginaResultado
      ), // MaterialPageRoute
    );
  }
}

void reiniciarQuiz() {
  setState(() {
    indice = 0;
    pontuacao = 0;
    selecionada = null;
    respondeu = false;
  });
  Navigator.pop(context);
}

  @override
Widget build(BuildContext context) {
  final pergunta = perguntas[indice];

  return Scaffold(
    appBar: AppBar(title: const Text('Quiz Flutter - Aula 03')),
    body: Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Pergunta ${indice + 1}/${perguntas.length}'),
              Text('Pontos: $pontuacao'),
            ],
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(pergunta.enunciado),
            ),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView.separated(
              itemCount: pergunta.alternativa.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, i) {
                final alternativa = pergunta.alternativa[i];
                final selecionada = i == selecionada;
                final correta = i == pergunta.correta;
                final mostrarFeedback = respondeu;
            Icon? icone;
            if (mostrarFeedback) {
              if (correta) icone = const Icon(Icons.check_circle);
              else if (estaSelecionada) icone = const Icon(Icons.cancel);
            }

            final estilo = FilledButton.styleFrom(
              backgroundColor: mostrarFeedback && estaSelecionada
                  ? (correta ? Colors.green : Colors.red)
                  : null,
            );

            return FilledButton(
              style: estilo,
              onPressed: () => _selecionarAlternativa(i),
              child: Row(
                children: [
                  CircleAvatar(child: Text(String.fromCharCode(65 + i))),
                  const SizedBox(width: 12),
                  Expanded(child: Text(pergunta.alternativa[i])),
                  if (icone != null) icone,
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 8),
        FilledButton.tonal(
          onPressed: respondeu ? proximaPergunta : null,
          child: Text(indice < perguntas.length - 1 ? 'Próxima' : 'Finalizar'),
        ),
      ],
    ),
  );
 }
}

class PaginaResultado extends StatelessWidget {
  final int pontuacao;
  final int total;
  final VoidCallback reiniciar;

  const PaginaResultado({
    super.key,
    required this.pontuacao,
    required this.total,
    required this.reiniciar,
  });

  @override
  Widget build(BuildContext context) {
    final percentual = (pontuacao / total) * 100;

    return Scaffold(
      appBar: AppBar(title: const Text('Resultado')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Você acertou $pontuacao de $total'),
            Text('Aproveitamento: ${percentual.toStringAsFixed(1)}%'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: reiniciar,
              child: const Text('Refazer Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
