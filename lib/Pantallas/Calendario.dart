import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_calendar/calendar.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class Calendario extends StatefulWidget {
  const Calendario({super.key, required this.titulo});

  final String titulo;

  @override
  State<Calendario> createState() => _CalendarioState();
}

class _CalendarioState extends State<Calendario> {
  FirebaseFirestore db = FirebaseFirestore.instance;

  TextEditingController _nombreEvento = TextEditingController();
  DateTime _fechaInicio = DateTime(1990, 1, 1, 0, 0, 0);
  DateTime _FechaFin = DateTime(2060, 12, 31, 23, 59, 59);
  bool _todoElDia = false;
  Color _color = Colors.blue;

  void _anadirEvento() {
    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setStateDialog) {
            return Dialog(
              child: Container(
                color: Colors.white,
                height: 500,
                width: 200,
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "Añadir Evento: ",
                        style: TextStyle(fontSize: 30),
                      ),
                      SizedBox(height: 10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          SizedBox(
                            width: 200,
                            child: TextField(
                              decoration: InputDecoration(
                                labelText: "Nombre evento",
                              ),
                              controller: _nombreEvento,
                              style: TextStyle(fontSize: 25),
                            ),
                          )
                        ],
                      ),
                      SizedBox(height: 5),

                      MaterialButton(
                        color: Colors.blue[100],
                        onPressed: () async {
                          await showDatePicker(
                            context: context,
                            initialDate: _fechaInicio.isAfter(DateTime(1990, 1, 1))
                                ? _fechaInicio
                                : DateTime.now(),
                            firstDate: DateTime(1990, 1, 1),
                            lastDate: DateTime(2060, 12, 31),
                          ).then((fecha) async {
                            if(fecha != null){
                              await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                              ).then((hora) {
                                  if (hora != null){
                                    fecha.add(
                                      Duration(
                                        hours: hora.hour,
                                        minutes: hora.minute,
                                      ),
                                    );
                                  }   
                                }
                              );
                            }
                          }
                          );
                        }
                        
                          /*
                          if (fecha != null) {
                            TimeOfDay? hora = await showTimePicker(
                              context: context,
                              initialTime: TimeOfDay.now(),
                            );

                              );
                            }

                          setStateDialog((){
                            _FechaFin = fecha;
                          });

                            
                          }
                        },
                        
                        child: Text(
                          "Fecha inicio: ${_fechaInicio.day}/${_fechaInicio.month}/${_fechaInicio.year}",
                        ),
                        */
                      ),

                      SizedBox(height: 5),
                      MaterialButton(
                        color: Colors.blue[100],
                        onPressed: () async {
                          DateTime? picked = await showDatePicker(
                            context: context,
                            initialDate: _FechaFin.isBefore(DateTime(2060, 12, 31))
                                ? _FechaFin
                                : DateTime.now(),
                            firstDate: DateTime(1990, 1, 1),
                            lastDate: DateTime(2060, 12, 31),
                          );
                          if (picked != null) {
                            setStateDialog(() {
                              _FechaFin = picked;
                            });
                          }
                        },
                        child: Text(
                          "Fecha fin: ${_FechaFin.day}/${_FechaFin.month}/${_FechaFin.year}",
                        ),
                      ),

                      SizedBox(height: 5),

                      MaterialButton(
                        color: _color,
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (context) {
                              final List<Color> colores = [
                                Colors.red,
                                Colors.pink,
                                Colors.orange,
                                Colors.yellow,
                                Colors.green,
                                Colors.teal,
                                Colors.blue,
                                Colors.indigo,
                                Colors.purple,
                                Colors.brown,
                                Colors.grey,
                                Colors.black,
                              ];
                              return Dialog(
                                child: Container(
                                  padding: EdgeInsets.all(16),
                                  height: 200,
                                  child: GridView.builder(
                                    gridDelegate:
                                        SliverGridDelegateWithFixedCrossAxisCount(
                                      crossAxisCount: 4,
                                      crossAxisSpacing: 8,
                                      mainAxisSpacing: 8,
                                    ),
                                    itemCount: colores.length,
                                    itemBuilder: (context, index) {
                                      return GestureDetector(
                                        onTap: () {
                                          setStateDialog(() {
                                            _color = colores[index];
                                          });
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: colores[index],
                                            shape: BoxShape.circle,
                                            border: _color == colores[index]
                                                ? Border.all(
                                                    width: 3,
                                                    color: Colors.black)
                                                : null,
                                          ),
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              );
                            },
                          );
                        },
                        child: Text(
                          "Seleccionar color",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),

                      SizedBox(height: 5),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text("Es de todo el dia "),
                          SizedBox(height: 5),
                          Checkbox(
                            value: _todoElDia,
                            onChanged: (value) {
                              setStateDialog(() {
                                _todoElDia = !_todoElDia;
                              });
                            },
                          )
                        ],
                      ),

                      Container(
                        color: Colors.amber,
                        child: const Text("En construcción"),
                      ),

                      SizedBox(height: 5),

                      MaterialButton(
                        onPressed: () {
                          Map<String, dynamic> evento = {};
                          evento["NombreEvento"] = _nombreEvento.text;
                          evento["Todo el Dia"] = _todoElDia;
                          evento["FechaInicio"] = _fechaInicio;
                          evento["FechaFin"] = _FechaFin;
                          evento["Color"] = _color.value;
                          db.collection("eventos").doc("${_nombreEvento.text}${_fechaInicio.year}${_fechaInicio.month}${_fechaInicio.day}").set(evento);
                          Navigator.of(context).pop();
                          //print(evento);
                        },
                        color: Colors.green,
                        child: Text("Guardar"),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  final List<Map> _eventos = [];

  void _leeBase() async {
    QuerySnapshot<Map<String, dynamic>> docs =
        await db.collection("eventos").get();

    for (int i = 0; i < docs.size; i++) {
      Map<String, dynamic> aux = {};
      aux["Nombre"] = docs.docs[i].get("Nombre");
      aux["FechaInicio"] =
          (docs.docs[i].get("FechaInicio") as Timestamp).toDate();
      aux["FechaFin"] = (docs.docs[i].get("FechaFin") as Timestamp).toDate();
      aux["Color"] = Color(docs.docs[i].get("Color"));
      aux["TodoElDia"] = docs.docs[i].get("TodoElDia");
      setState(() {
        _eventos.add(aux);
      });
    }
  }

  @override
  void initState() {
    _leeBase();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SfCalendar(
        view: CalendarView.month,
        dataSource: MeetingDataSource(_getDataSource(_eventos)),
        monthViewSettings: const MonthViewSettings(
          appointmentDisplayMode: MonthAppointmentDisplayMode.appointment,
          showAgenda: true,
        ),
      ),
      /*floatingActionButton: FloatingActionButton(
        onPressed: () async{
          await _anadirEvento().then((value){ //el void del profe es diferente por eso no le suelta error a el
          setState(() {
            _leeBase();
          });
          });
        },
        tooltip: "añadir evento",
        child: Icon(Icons.add),
      ),*/
    );
  }

  List<Meeting> _getDataSource(List<Map> eventos) {
    final List<Meeting> meetings = <Meeting>[];
    for (int i = 0; i < eventos.length; i++) {
      meetings.add(
        Meeting(
          eventos[i]["Nombre"],
          eventos[i]["FechaInicio"],
          eventos[i]["FechaFin"],
          eventos[i]["Color"],
          eventos[i]["TodoElDia"],
        ),
      );
    }
    return meetings;
  }
}

class MeetingDataSource extends CalendarDataSource {
  MeetingDataSource(List<Meeting> source) {
    appointments = source;
  }

  @override
  DateTime getStartTime(int index) => _getMeetingData(index).from;

  @override
  DateTime getEndTime(int index) => _getMeetingData(index).to;

  @override
  String getSubject(int index) => _getMeetingData(index).eventName;

  @override
  Color getColor(int index) => _getMeetingData(index).background;

  @override
  bool isAllDay(int index) => _getMeetingData(index).isAllDay;

  Meeting _getMeetingData(int index) {
    final dynamic meeting = appointments![index];
    late final Meeting meetingData;
    if (meeting is Meeting) {
      meetingData = meeting;
    }
    return meetingData;
  }
}

class Meeting {
  Meeting(this.eventName, this.from, this.to, this.background, this.isAllDay);

  String eventName;
  DateTime from;
  DateTime to;
  Color background;
  bool isAllDay;
}