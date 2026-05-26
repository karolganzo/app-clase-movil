import 'package:flutter/material.dart';
import  'package:cloud_firestore/cloud_firestore.dart';

class Principal extends StatefulWidget {
  const Principal({super.key, required this.titulo});

  final String titulo;

  @override
  State<Principal> createState() => _PrincipalState();
}

class _PrincipalState extends State<Principal> {
   FirebaseFirestore db = FirebaseFirestore.instance;
  
  void _leerDatoNube() async{
    DocumentSnapshot elDoc = await db.collection("prueba").doc("miPagina").get();
    setState(() {
      _counter = elDoc.get("elContador");  
    });
    
  }

  double _counter = 0;

  void _incrementCounter() {
    
    setState(() {
      _counter+=2;
    });
  }

  void _decrementCounter(){
    setState(() {
      _counter-=2;
    });
  }
  @override
  void initState() {
    _leerDatoNube();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.titulo),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text('Has presionado el boton $_counter veces',
            style: TextStyle(fontSize: _counter),
            ),
            MaterialButton(
              onPressed: () {}, 
              color: Colors.amber,
              child: Text("Hola",
              ),
              ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: _incrementCounter,
        tooltip: 'Aumenta',
        child: const Icon(Icons.add),),
        SizedBox(
          height: 30,
        ),
          FloatingActionButton(onPressed: _decrementCounter,
        tooltip: 'Decrement',
        child: const Icon(Icons.minimize),)
        ],
        
      ),

    );
  }
}
