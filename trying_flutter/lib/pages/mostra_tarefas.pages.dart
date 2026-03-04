import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class TarefasPage extends StatefulWidget {
  const TarefasPage({super.key});

  @override
  State<TarefasPage> createState() => _TarefasPageState();
}

class _TarefasPageState extends State<TarefasPage> {

  List tarefas = [];

  @override
  void initState() {
    super.initState();
    buscarUsuarios();
  }

   Future<void> buscarUsuarios() async {
    final response = await http.get(
      Uri.parse('http://localhost:3000/tarefas'),
    );

    if (response.statusCode == 200) {
      final dados = jsonDecode(response.body);
      setState(() {
        tarefas = dados;
      });
    } else {
      print('Erro ao buscar dados');
    }
  } 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("API")),
      body: ListView.builder(
        itemCount: tarefas.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(tarefas[index]['titulo'].toString()),
            subtitle: Text('Responsável: ' + tarefas[index]['responsavel'].toString() + '\n' +
                            'Status: ' + tarefas[index]['status'].toString(),));
        },
      ),
    );
  }
}