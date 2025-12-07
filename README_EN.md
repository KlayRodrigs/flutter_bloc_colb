# bloc_colb

This project demonstrates the implementation of the BLoC (Business Logic Component) pattern in Flutter using the official `flutter_bloc` and `bloc` packages.

##### In the main branch we have BLoC without external package;
##### In the with-bloc-package branch we use the flutter_bloc package;

## About the implementation in the with-bloc-package branch

In the `with-bloc-package` branch, we implement BLoC using the `flutter_bloc` package, which provides abstractions for managing state with Bloc and Cubit classes. This approach simplifies the implementation by leveraging the package's utilities for event handling and state management, reducing boilerplate code compared to manual implementations.

### Main structure

- `lib/blocs/`: Contains the implemented BLoCs, such as `ClientBloc`, which extends the Bloc class from the flutter_bloc package to manage state related to clients.
- `lib/`: Main Flutter application code.

The focus is to show how BLoC can be applied using the official package, providing a more standardized and maintainable way to handle state in Flutter applications.

For comparison, in the `main` branch, you find the same application implemented manually without external packages, accompanied by an explanatory README about that implementation.
