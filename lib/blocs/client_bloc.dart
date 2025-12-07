import 'package:bloc/bloc.dart';
import 'package:bloc_colb/blocs/client_events.dart';
import 'package:bloc_colb/blocs/client_state.dart';
import 'package:bloc_colb/repository/clients_repository.dart';

class ClientBloc extends Bloc<ClientEvent, ClientState> {
  final _clientRepository = ClientsRepository();

  ClientBloc() : super(ClientInitialState()) {
    on<LoadClientsEvent>((event, emit) {
      emit(ClientSuccessState(clients: _clientRepository.loadClients()));
    });

    on<AddClientEvent>((event, emit) {
      emit(
        ClientSuccessState(clients: _clientRepository.addClient(event.client)),
      );
    });

    on<RemoveClientEvent>((event, emit) {
      emit(
        ClientSuccessState(
          clients: _clientRepository.removeClient(event.client),
        ),
      );
    });
  }
}
