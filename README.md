# bloc_colb

Este projeto demonstra a implementação do padrão BLoC (Business Logic Component) em Flutter sem o uso do pacote oficial `flutter_bloc`.

##### Na branch main temos BLoC sem package externo;
##### Na branch with-bloc-package usamos o package flutter_bloc;

## Sobre a implementação na branch main

Na branch `main`, implementamos o BLoC manualmente, utilizando Streams para gerenciar o estado da aplicação. Essa abordagem permite um controle mais granular sobre o fluxo de dados e a lógica de negócio, evitando dependências externas e oferecendo uma compreensão mais profunda do funcionamento interno do padrão.

### Estrutura principal

- `lib/blocs/`: Contém os BLoCs implementados, como `ClientBloc`, que gerencia o estado relacionado aos clientes utilizando Streams para comunicação assíncrona.
- `lib/`: Código principal da aplicação Flutter.

O foco é mostrar como o BLoC pode ser aplicado de forma pura, sem abstrações adicionais, facilitando o aprendizado e a customização.

Para uma comparação, na branch `with-bloc-package`, você encontra a mesma aplicação utilizando o pacote `flutter_bloc`, acompanhada de um README explicativo sobre essa implementação.
