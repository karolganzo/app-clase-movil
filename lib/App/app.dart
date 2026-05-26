import 'package:flutter/material.dart';
import 'package:frankie2026_2/Navegador/Navegador.dart';

class Frankie extends StatelessWidget {
  const Frankie({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Frankie', 
      
      theme: ThemeData(
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(235, 247, 15, 177)
          ),
      ),
      home:  Navegador(),
    );
    }
}

