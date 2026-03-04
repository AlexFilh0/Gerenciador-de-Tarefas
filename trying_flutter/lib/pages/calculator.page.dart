import 'package:flutter/material.dart';
import 'package:trying_flutter/enums/operation.type.dart';
import 'package:trying_flutter/widget/button.widget.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPage();
}

class _CalculatorPage extends State<CalculatorPage> {
    //Declaração de variáveis
    late String displayNumber;
    OperationTypeEnum? operationType;

  //Inicialização de variáveis
  @override
  void initState() {
    displayNumber = "0";
    operationType = null;
    super.initState();
  }

  //Definindo o tipo de operação e alterando a visão no display
  void setOperationType(OperationTypeEnum newType) {
    setState(() {
      operationType = newType;
      displayNumber += newType.symbol;
    });
  }

  //Limpando o display
  void clear() {
    setState(() {
      displayNumber = "0";
      operationType = null;
    });
  }

  //Adiciona o número na tela
  void addNumber(String stringNumber) {
    setState(() {
      if(displayNumber == "0") {
        displayNumber = stringNumber;
      } else {
        displayNumber += stringNumber;
      }
    });
  }

  //Limpa um número (backspace)
  void backSpace() {
    setState(() {
      displayNumber = displayNumber;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculadora")),
      body: Column(
        children: [
          Container( //Retângulo com o resultado da conta
            height: 200,
            width: double.maxFinite,
            color: Colors.amberAccent,
            child: Align(
              alignment: AlignmentGeometry.bottomLeft,
              child: Text(
                displayNumber, //Resultado da operação
                style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold),),
            ),
          ),
          SizedBox(height: 20),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
            Row( //Primeira linha 
              children: [
                ButtonWidget(text: "C", onPressed: (){clear();}, color: Colors.orange,),
                ButtonWidget(text: "\u232B", onPressed: (){}, color: Colors.blue),
                ButtonWidget(text: "/", onPressed: (){setOperationType(OperationTypeEnum.division);}, color: const Color.fromARGB(255, 39, 73, 73), textColor: Colors.white,),
              ],
            ),
            Row( //Segunda linha
                children: [
                ButtonWidget(text: "7", onPressed: (){addNumber("7");}),
                ButtonWidget(text: "8", onPressed: (){addNumber("8");}),
                ButtonWidget(text: "9", onPressed: (){addNumber("9");}),
                ButtonWidget(text: "*", onPressed: (){setOperationType(OperationTypeEnum.multiplication);}, color: const Color.fromARGB(255, 39, 73, 73), textColor: Colors.white),
                ],
            ),
            Row( //Terceira linha
                children: [
                ButtonWidget(text: "4", onPressed: (){addNumber("4");}),
                ButtonWidget(text: "5", onPressed: (){addNumber("5");}),
                ButtonWidget(text: "6", onPressed: (){addNumber("6");}),
                ButtonWidget(text: "-", onPressed: (){setOperationType(OperationTypeEnum.subtraction);}, color: const Color.fromARGB(255, 39, 73, 73), textColor: Colors.white),
                ]
            ),
            Row( //Quarta linha
                children: [
                ButtonWidget(text: "1", onPressed: (){addNumber("1");}),
                ButtonWidget(text: "2", onPressed: (){addNumber("2");}),
                ButtonWidget(text: "3", onPressed: (){addNumber("3");}),
                ButtonWidget(text: "+", onPressed: (){setOperationType(OperationTypeEnum.additon);}, color: const Color.fromARGB(255, 39, 73, 73), textColor: Colors.white),
                ]
            ),
            Row( //Quinta linha
                children: [
                ButtonWidget(text: "0", onPressed: (){addNumber("0");}),
                ButtonWidget(text: ",", onPressed: (){}),
                ButtonWidget(text: "=", onPressed: (){}, color: const Color.fromARGB(255, 49, 230, 43), textColor: Colors.white),
                ]
            ),
          ],)
        ],
      ),
      );
  }
}