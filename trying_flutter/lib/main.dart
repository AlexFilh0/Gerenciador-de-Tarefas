import 'package:flutter/material.dart';
import 'package:trying_flutter/pages/calculator.page.dart';
import 'package:trying_flutter/pages/mostra_tarefas.pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: const TarefasPage(),
    );  
  }
}
