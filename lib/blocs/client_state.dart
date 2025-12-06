import '../models/client.dart';

abstract class ClientState {
  final List<Client> clients;
  
  ClientState({required this.clients});
}

class ClientInitialState extends ClientState {
  ClientInitialState() : super(clients: []);
}

class ClientSuccessState extends ClientState {
  ClientSuccessState({required super.clients});
}