import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class ubicacion extends StatefulWidget {
  const ubicacion({super.key, required this.titulo});

  final String titulo;

  @override
  State<ubicacion> createState() => _ubicacionState();
}

class _ubicacionState extends State<ubicacion> {
  double lat = 0;
  double long = 0;
  
  final MapController _mapController = MapController();
  bool _cargando = false;

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Los servicios de ubicación están deshabilitados.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Permisos de ubicación denegados.');
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      return Future.error('Permisos denegados permanentemente.');
    } 

    return await Geolocator.getCurrentPosition();
  }

  void _obtenerUbicacionYCentrarMapa() async {
    setState(() {
      _cargando = true;
    });

    try {
      Position pos = await _determinePosition();
      
      setState(() {
        lat = pos.latitude;
        long = pos.longitude;
        _cargando = false;
      });

      _mapController.move(LatLng(lat, long), 16.0);
      
    } catch (e) {
      setState(() {
        _cargando = false;
      });
      print("Error: $e");
    }
  }

  void _zoomIn() {
    final zoomActual = _mapController.camera.zoom;
    final centroActual = _mapController.camera.center;
    _mapController.move(centroActual, zoomActual + 1);
  }

  void _zoomOut() {
    final zoomActual = _mapController.camera.zoom;
    final centroActual = _mapController.camera.center;
    _mapController.move(centroActual, zoomActual - 1);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.titulo),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text("Latitud: $lat", style: const TextStyle(fontSize: 16)),
                Text("Longitud: $long", style: const TextStyle(fontSize: 16)),
              ],
            ),
          ),
          
          Expanded(
            child: FlutterMap(
              mapController: _mapController,
              options: const MapOptions(
                initialCenter: LatLng(19.4326, -99.1332), // Inicia en CDMX por defecto
                initialZoom: 5.0,
              ),
              children: [
                TileLayer(
                  urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                  userAgentPackageName: 'com.tuproyecto.frankie',
                ),
                if (lat != 0 && long != 0)
                  MarkerLayer(
                    markers: [
                      Marker(
                        point: LatLng(lat, long),
                        width: 50,
                        height: 50,
                        child: const Icon(
                          Icons.location_pin,
                          color: Colors.red,
                          size: 40,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ],
      ),
      
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton.small(
            onPressed: _zoomIn,
            heroTag: "btnZoomIn",
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          
          // Botón para Zoom Out (-)
          FloatingActionButton.small(
            onPressed: _zoomOut,
            heroTag: "btnZoomOut",
            child: const Icon(Icons.remove),
          ),
          const SizedBox(height: 16),
          
          FloatingActionButton.extended(
            onPressed: _cargando ? null : _obtenerUbicacionYCentrarMapa,
            heroTag: "btnUbicacion",
            icon: _cargando 
                ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                : const Icon(Icons.my_location),
            label: Text(_cargando ? "Buscando..." : "Mi Ubicación"),
            backgroundColor: Theme.of(context).colorScheme.inversePrimary,
          ),
        ],
      ),
    );
  }
} 