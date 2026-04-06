# Descrição do Projeto

## Domínio escolhido
Controle de Hábitos.

## Funcionalidades implementadas
- Exibição de uma lista com quatro hábitos.
- Marcação de hábito como concluído.
- Alternância de favorito usando booleano e ícones `Icons.favorite` e `Icons.favorite_border`.
- Contador de hábitos concluídos.
- Contador de interações totais.
- Mensagem motivacional dinâmica atualizada em tempo real.
- Uso de `ElevatedButton` para atualizar a mensagem.
- Uso de `FloatingActionButton` para incrementar o contador de interações.

## Explicação do uso de estado
O projeto utiliza `StatefulWidget` na tela principal para armazenar e atualizar:
- lista de hábitos;
- status de concluído de cada hábito;
- status de favorito de cada hábito;
- contador de interações;
- mensagem dinâmica exibida na tela.

Sempre que o usuário interage com a interface, a função correspondente chama `setState()`, garantindo que a tela seja redesenhada com os novos valores.

## Organização do código
A lógica de atualização foi separada em métodos privados:
- `_toggleHabitCompleted()`
- `_toggleHabitFavorite()`
- `_showProgressMessage()`
- `_incrementInteractionCounter()`

Isso evita colocar lógica diretamente dentro do `build()`.
