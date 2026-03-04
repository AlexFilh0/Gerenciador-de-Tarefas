import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  const ButtonWidget(
    { //Método construtor
      super.key,
      required this.text,
      required this.onPressed,
      this.color,
      this.textColor
    }
  );
  
  //Parâmetros do botão
  final String text;
  final VoidCallback onPressed;
  final Color? color;
  final Color? textColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: SizedBox(
          height: 70,
          child: ElevatedButton(
            onPressed: onPressed, //onPressed: onPressed -> o segundo onPressed é o parâmetro criado
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10)
              ),
              backgroundColor: color ?? Colors.blueGrey, //color ?? -> color é o parâmetro
              foregroundColor: textColor ?? Colors.black
            ),
            child: Text(
              text, //Parâmetro de texto
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)
            )
          ),
        ),
      ),
    );
  }
}