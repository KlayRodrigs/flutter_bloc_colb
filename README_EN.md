# bloc_colb

This project demonstrates the implementation of the BLoC (Business Logic Component) pattern in Flutter without using the official `flutter_bloc` package.

##### In the main branch we have BLoC without external package;
##### In the with-bloc-package branch we use the flutter_bloc package;

## About the implementation in the main branch

In the `main` branch, we implement BLoC manually, using Streams to manage the application state. This approach allows more granular control over data flow and business logic, avoiding external dependencies and providing a deeper understanding of the pattern's internal workings.

### Main structure

- `lib/blocs/`: Contains the implemented BLoCs, such as `ClientBloc`, which manages state related to clients using Streams for asynchronous communication.
- `lib/`: Main Flutter application code.

The focus is to show how BLoC can be applied in a pure way, without additional abstractions, facilitating learning and customization.

For comparison, in the `with-bloc-package` branch, you find the same application using the `flutter_bloc` package, accompanied by an explanatory README about that implementation.
