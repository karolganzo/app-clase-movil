import 'package:flutter/material.dart';

class Calculadora extends StatefulWidget {
  const Calculadora({super.key, required this.titulo});

  final String titulo;

  @override
  State<Calculadora> createState() => _CalculadoraState();
}

class _CalculadoraState extends State<Calculadora> {
  
  TextEditingController _pantallacalculadora  = TextEditingController(text: "0");
  
  double _valorActual = 0;
  double _numeroAnterior = 0;
  String _operadorActual = "";
  bool _limpiarPantalla = false;

  late Widget _tecladoCalculadora;

  void _presionarBotonCalculadora(int n) {
    setState(() {
      if (_limpiarPantalla) {
        _valorActual = n.toDouble();
        _limpiarPantalla = false;
      } else {
        _valorActual = _valorActual * 10 + n;
      }
      
      if (_valorActual == _valorActual.toInt()) {
        _pantallacalculadora.text = _valorActual.toInt().toString();
      } else {
        _pantallacalculadora.text = _valorActual.toString();
      }
    }); 
  }

  void operacion(String op) {
    setState(() {
      // Botón de limpiar todo (Clear)
      if (op == "C") {
        _valorActual = 0;
        _numeroAnterior = 0;
        _operadorActual = "";
        _pantallacalculadora.text = "0";
        return;
      }

      if (op == "=") {
        if (_operadorActual == "+") _valorActual = _numeroAnterior + _valorActual;
        if (_operadorActual == "-") _valorActual = _numeroAnterior - _valorActual;
        if (_operadorActual == "*") _valorActual = _numeroAnterior * _valorActual;
        if (_operadorActual == "/") {
          _valorActual = _valorActual == 0 ? 0 : (_numeroAnterior / _valorActual);
        }
        
        if (_valorActual == _valorActual.toInt()) {
          _pantallacalculadora.text = _valorActual.toInt().toString();
        } else {
          _pantallacalculadora.text = _valorActual.toString();
        }
        
        _operadorActual = "";
        _limpiarPantalla = true; 
        
      } else {
        _numeroAnterior = _valorActual;
        _operadorActual = op;
        _limpiarPantalla = true;
      }
    });
  }

  Widget _construyeTeclado() {
    List<Widget> fila = [];
    for (int i = 0; i < 3; i++) {
      List<Widget> columna = [];
      for (int j = 1; j < 4; j++) {
        columna.add(
          MaterialButton(
            onPressed: () {
              _presionarBotonCalculadora(j + i * 3);
            },
            color: Colors.black,
            child: Text(
              "${j + i * 3}", 
              style: const TextStyle(color: Colors.white, fontSize: 25),
            ),
          ),
        );
        columna.add(const SizedBox(width: 10));
      }
      
      fila.add(
        Row(
          mainAxisAlignment: MainAxisAlignment.center, 
          children: columna,
        ),
      );
      fila.add(const SizedBox(height: 10));
    }
    
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: fila,
    );
  }

  @override
  void initState() {
    super.initState();
    _tecladoCalculadora = _construyeTeclado();
  }

  Widget _botonOperacion(String op, {Color colorFondo = Colors.orange}) {
    return MaterialButton(
      onPressed: () {
        operacion(op);
      },
      color: colorFondo,
      child: Text(
        op, 
        style: const TextStyle(color: Colors.white, fontSize: 25),
      ),
    );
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
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 20),
              child: TextField(
                controller: _pantallacalculadora,
                textAlign: TextAlign.right,
                readOnly: true,
                style: const TextStyle(fontSize: 35),
              ),
            ),
              
            _tecladoCalculadora,
              
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botonOperacion("C", colorFondo: Colors.redAccent),
                const SizedBox(width: 10),
                MaterialButton(
                  onPressed: () {
                    _presionarBotonCalculadora(0);
                  },
                  color: Colors.black,
                  child: const Text(
                    "0", 
                    style: TextStyle(color: Colors.white, fontSize: 25),
                  ),
                ),
                const SizedBox(width: 10),
                _botonOperacion("=", colorFondo: Colors.green),
              ],
            ),
            
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _botonOperacion("+"),
                const SizedBox(width: 10),
                _botonOperacion("-"),
                const SizedBox(width: 10),
                _botonOperacion("*"),
                const SizedBox(width: 10),
                _botonOperacion("/"),
              ],
            )
          ],
        ),
      ),
    );
  }
}