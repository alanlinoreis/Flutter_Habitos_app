import 'package:flutter/material.dart';

import 'models/habit.dart';

void main() {
  runApp(const HabitsApp());
}

class HabitsApp extends StatelessWidget {
  const HabitsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Controle de Hábitos',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HabitsHomePage(),
    );
  }
}

class HabitsHomePage extends StatefulWidget {
  const HabitsHomePage({super.key});

  @override
  State<HabitsHomePage> createState() => _HabitsHomePageState();
}

class _HabitsHomePageState extends State<HabitsHomePage> {
  final List<Habit> _habits = [
    Habit(name: 'Beber água', description: 'Tomar pelo menos 2 litros por dia'),
    Habit(name: 'Estudar Flutter', description: 'Praticar widgets e estado'),
    Habit(name: 'Ler 20 minutos', description: 'Manter constância na leitura'),
    Habit(name: 'Fazer caminhada', description: 'Movimentar o corpo diariamente'),
  ];

  int _interactionCounter = 0;
  String _statusMessage = 'Comece a interagir com seus hábitos!';

  void _incrementInteractionCounter() {
    setState(() {
      _interactionCounter++;
      _statusMessage = _buildMotivationalMessage();
    });
  }

  void _toggleHabitCompleted(int index) {
    setState(() {
      _habits[index].isCompleted = !_habits[index].isCompleted;
      _interactionCounter++;
      _statusMessage = _habits[index].isCompleted
          ? 'Muito bem! Você concluiu: ${_habits[index].name}.'
          : 'Tudo bem! O hábito ${_habits[index].name} voltou para pendente.';
    });
  }

  void _toggleHabitFavorite(int index) {
    setState(() {
      _habits[index].isFavorite = !_habits[index].isFavorite;
      _interactionCounter++;
      _statusMessage = _habits[index].isFavorite
          ? 'Hábito favorito marcado: ${_habits[index].name}.'
          : 'Hábito removido dos favoritos: ${_habits[index].name}.';
    });
  }

  void _showProgressMessage() {
    setState(() {
      _interactionCounter++;
      _statusMessage = _buildMotivationalMessage();
    });
  }

  int get _completedHabitsCount {
    return _habits.where((habit) => habit.isCompleted).length;
  }

  int get _favoriteHabitsCount {
    return _habits.where((habit) => habit.isFavorite).length;
  }

  String _buildMotivationalMessage() {
    final int completed = _completedHabitsCount;

    if (completed == _habits.length) {
      return 'Excelente! Todos os hábitos do dia foram concluídos.';
    }
    if (completed >= 3) {
      return 'Ótimo progresso! Você está quase finalizando sua rotina.';
    }
    if (completed >= 1) {
      return 'Boa! Continue assim, pequenos passos geram grandes resultados.';
    }
    return 'Vamos começar? Concluir o primeiro hábito já é uma vitória.';
  }

  Color _statusColor() {
    if (_completedHabitsCount == _habits.length) {
      return Colors.green.shade100;
    }
    if (_completedHabitsCount > 0) {
      return Colors.teal.shade100;
    }
    return Colors.orange.shade100;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Controle de Hábitos'),
        centerTitle: true,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementInteractionCounter,
        tooltip: 'Incrementar interações',
        child: const Icon(Icons.add),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Resumo do dia',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text('Hábitos concluídos: $_completedHabitsCount/${_habits.length}'),
                    Text('Favoritos marcados: $_favoriteHabitsCount'),
                    Text('Interações totais: $_interactionCounter'),
                    const SizedBox(height: 12),
                    ElevatedButton.icon(
                      onPressed: _showProgressMessage,
                      icon: const Icon(Icons.insights),
                      label: const Text('Atualizar mensagem motivacional'),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: _statusColor(),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                _statusMessage,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              'Lista de hábitos',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: _habits.length,
                itemBuilder: (context, index) {
                  final habit = _habits[index];

                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                      leading: IconButton(
                        onPressed: () => _toggleHabitFavorite(index),
                        icon: Icon(
                          habit.isFavorite ? Icons.favorite : Icons.favorite_border,
                          color: habit.isFavorite ? Colors.red : Colors.grey,
                        ),
                      ),
                      title: Text(
                        habit.name,
                        style: TextStyle(
                          decoration: habit.isCompleted
                              ? TextDecoration.lineThrough
                              : TextDecoration.none,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      subtitle: Text(habit.description),
                      trailing: ElevatedButton(
                        onPressed: () => _toggleHabitCompleted(index),
                        child: Text(
                          habit.isCompleted ? 'Desfazer' : 'Concluir',
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
