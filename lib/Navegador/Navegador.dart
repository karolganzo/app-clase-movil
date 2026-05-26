import 'package:flutter/material.dart';
import 'package:frankie2026_2/Pantallas/Calendario.dart';
import 'package:frankie2026_2/Pantallas/Correo.dart';
import 'package:frankie2026_2/Pantallas/calculadora.dart';
import 'package:frankie2026_2/Pantallas/principal.dart';
import 'package:frankie2026_2/Pantallas/ubicacion.dart';

class Navegador extends StatefulWidget{
    const Navegador({super.key});
    
    @override
    State<Navegador> createState() => _NavegadorState();
}

class _NavegadorState extends State<Navegador>{
    Widget _cuerpo = const Principal(titulo: "Pantalla Principal");
    List<Widget> _pantallas = [];
    int _indicePantalla = 2;
    
    void _cambiaPantalla(int value){
        setState(() {
            _indicePantalla = value;
            _cuerpo = _pantallas[_indicePantalla];
        });
    }

    @override  
    void initState(){
        super.initState();
        _pantallas.add(const Principal(titulo: "Pantalla Principal"));
        _pantallas.add(const Correo(titulo: "Pantalla de correo "));
        _pantallas.add(const Calculadora(titulo: "Calculadora "));
        _pantallas.add(const ubicacion(titulo: "Localización "));
        _pantallas.add(const Calendario(titulo: "Calendario "));
        
        _cuerpo = _pantallas[_indicePantalla];    
    }
    
    @override
    Widget build(BuildContext context){
        return Scaffold(
            body: _cuerpo,
            bottomNavigationBar: 
            BottomNavigationBar(
                type: BottomNavigationBarType.shifting,
                currentIndex: _indicePantalla,
                onTap: _cambiaPantalla,
                items: const [
                    BottomNavigationBarItem(icon: Icon(Icons.home), label: "Principal", backgroundColor: Colors.pinkAccent),
                    BottomNavigationBarItem(icon: Icon(Icons.mail), label: "Correo", backgroundColor: Colors.greenAccent),
                    BottomNavigationBarItem(icon: Icon(Icons.calculate), label: "Calculadora", backgroundColor: Colors.purpleAccent),
                    BottomNavigationBarItem(icon: Icon(Icons.location_pin), label: "Localización", backgroundColor: Color.fromARGB(255, 12, 45, 227)),
                    BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Calendario", backgroundColor: Colors.orange)
                ]
            ),
        );
    }
}