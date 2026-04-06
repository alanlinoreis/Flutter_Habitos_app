# Controle de Hábitos Interativo

Projeto Flutter desenvolvido com base no enunciado da atividade sobre **interfaces com estado**.

## Domínio escolhido
Controle de Hábitos.

## Funcionalidades implementadas
- Lista de hábitos.
- Marcar hábito como concluído.
- Marcar hábito como favorito.
- Contador de hábitos concluídos.
- Contador de favoritos.
- Contador de interações.
- Mensagem motivacional dinâmica.
- `ElevatedButton` com ação vinculada.
- `FloatingActionButton` que incrementa o contador de interações.

## Como executar
1. Instale o Flutter SDK.
2. Abra a pasta do projeto.
3. Execute:
   ```bash
   flutter pub get
   flutter run
   ```

## Estrutura principal
- `lib/main.dart`: interface principal e gerenciamento de estado.
- `lib/models/habit.dart`: modelo de dados dos hábitos.
- `pubspec.yaml`: configuração do projeto.
