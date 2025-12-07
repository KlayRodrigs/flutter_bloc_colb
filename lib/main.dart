import 'package:bloc_colb/blocs/client_bloc.dart';
import 'package:bloc_colb/blocs/client_events.dart';
import 'package:bloc_colb/blocs/client_state.dart';
import 'package:bloc_colb/models/client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late final ClientBloc bloc;

  @override
  void initState() {
    super.initState();
    bloc = ClientBloc();
    bloc.add(LoadClientsEvent());
  }

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,

        title: Text(widget.title),
      ),
      body: BlocBuilder<ClientBloc, ClientState>(
        bloc: bloc,
        builder: (context, state) {
          if(state is ClientInitialState){
            return const Center(child: CircularProgressIndicator());
          } 
          else  if (state is ClientSuccessState) {
            return ListView.separated(
              shrinkWrap: true,
              itemCount: state.clients.length,
              itemBuilder: (context, index) {
                final client = state.clients[index];
                return Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(client.nome),
                      IconButton(
                        icon: const Icon(Icons.delete),
                        onPressed: () {
                          bloc.add(RemoveClientEvent(client: client));
                        },
                      ),
                    ],
                  ),
                );
              },
              separatorBuilder: (context, index) {
                return const Divider();
              },
            );
          }
          else {
            return const Center(child: Text('Error'));
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          bloc.add(AddClientEvent(client: Client(nome: 'Ainara')));
        },
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
