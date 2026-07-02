import 'package:copa/visao/TelaInicial.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const GaleriaSelecao());
}

class GaleriaSelecao extends StatelessWidget {
  const GaleriaSelecao({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      
        title: 'Album da Seleção',
       theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFF071B14),
        useMaterial3: true,
  
        ),
        home: TelaInicial(),
      );
    
  }
}