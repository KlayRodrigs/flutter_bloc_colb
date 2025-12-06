import '../models/client.dart';

class ClientsRepository {
  List<Client> clients = [];

  List<Client> loadClients() {
    clients.addAll([Client(nome: "John Doe"), Client(nome: "Jane Smith")]);
    return clients;
  }

  List<Client> addClient(Client client) {
    clients.add(client);
    return clients;
  }

  List<Client> removeClient(Client client) {
    clients.remove(client);
    return clients;
  }
}
