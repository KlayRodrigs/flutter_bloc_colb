# bloc_colb

Este projeto demonstra a implementação do padrão BLoC (Business Logic Component) em Flutter utilizando o pacote oficial `flutter_bloc` e `bloc`.

##### Na branch main temos BLoC sem package externo;
##### Na branch with-bloc-package usamos o package flutter_bloc;

## Sobre a implementação na branch with-bloc-package

Na branch `with-bloc-package`, implementamos o BLoC utilizando o pacote `flutter_bloc`, que fornece abstrações para gerenciar o estado com classes Bloc e Cubit. Essa abordagem simplifica a implementação aproveitando as utilidades do pacote para tratamento de eventos e gerenciamento de estado, reduzindo código boilerplate em comparação com implementações manuais.

### Estrutura principal

- `lib/blocs/`: Contém os BLoCs implementados, como `ClientBloc`, que estende a classe Bloc do pacote flutter_bloc para gerenciar o estado relacionado aos clientes.
- `lib/`: Código principal da aplicação Flutter.

O foco é mostrar como o BLoC pode ser aplicado utilizando o pacote oficial, fornecendo uma maneira mais padronizada e sustentável de lidar com o estado em aplicações Flutter.

Para uma comparação, na branch `main`, você encontra a mesma aplicação implementada manualmente sem pacotes externos, acompanhada de um README explicativo sobre essa implementação.
