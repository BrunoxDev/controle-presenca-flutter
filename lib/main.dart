import 'package:flutter/material.dart';

void main() => runApp(const App());

class Aluno {
  Aluno(this.nome);
  final String nome;
  bool presente = false;
}

class App extends StatelessWidget {
  const App({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        title: 'Controle de Presença',
        theme: ThemeData(colorSchemeSeed: Colors.teal, useMaterial3: true),
        home: const PaginaChamada(),
      );
}

class PaginaChamada extends StatefulWidget {
  const PaginaChamada({super.key});
  @override
  State<PaginaChamada> createState() => _PaginaChamadaState();
}

class _PaginaChamadaState extends State<PaginaChamada> {
  final _alunos = [
    'Ana Beatriz', 'Carlos Eduardo', 'Fernanda Lima', 'Gabriel Santos',
    'Juliana Costa', 'Lucas Oliveira', 'Maria Clara', 'Pedro Henrique',
  ].map(Aluno.new).toList();
  String _busca = '';

  @override
  Widget build(BuildContext context) {
    final visiveis = _alunos
        .where((a) => a.nome.toLowerCase().contains(_busca.toLowerCase()))
        .toList();
    final presentes = _alunos.where((a) => a.presente).length;
    final pct = (_alunos.isEmpty ? 0 : presentes / _alunos.length * 100);
    return Scaffold(
      appBar: AppBar(title: const Text('Chamada — Turma')),
      body: Column(children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (v) => setState(() => _busca = v),
            decoration: const InputDecoration(
                labelText: 'Buscar aluno',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder()),
          ),
        ),
        ListTile(
          title: Text('Presentes: $presentes/${_alunos.length} '
              '(${pct.toStringAsFixed(0)}%)'),
          trailing: TextButton(
            onPressed: () =>
                setState(() => _alunos.forEach((a) => a.presente = true)),
            child: const Text('Todos presentes'),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: visiveis.length,
            itemBuilder: (_, i) {
              final aluno = visiveis[i];
              return CheckboxListTile(
                title: Text(aluno.nome),
                subtitle: Text(aluno.presente ? 'Presente' : 'Falta'),
                value: aluno.presente,
                onChanged: (v) => setState(() => aluno.presente = v ?? false),
              );
            },
          ),
        ),
      ]),
    );
  }
}
