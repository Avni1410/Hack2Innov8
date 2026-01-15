import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../services/location_service.dart';
import '../services/maps_service.dart';
//import '../models/hospital.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  _MapScreenState createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? mapController;
  LatLng? currentLocation;
  Set<Marker> markers = {};

  @override
  void initState() {
    super.initState();
    loadLocation();
  }

  void loadLocation() async {
    final position = await LocationService.getCurrentLocation();
    setState(() {
      currentLocation = LatLng(position.latitude, position.longitude);
    });

    loadHospitals();
  }

  void loadHospitals() async {
    if (currentLocation == null) return;

    final hospitals = await MapsService.getNearbyHospitals(
      currentLocation!.latitude,
      currentLocation!.longitude,
    );

    setState(() {
      markers = hospitals.map((h) => Marker(
        markerId: MarkerId(h.name),
        position: LatLng(h.lat, h.lng),
        infoWindow: InfoWindow(title: h.name),
      )).toSet();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (currentLocation == null) {
      return Scaffold(
        appBar: AppBar(title: Text("SwasthyaAI Map Demo")),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text("SwasthyaAI Map Demo")),
      body: GoogleMap(
        initialCameraPosition: CameraPosition(
          target: currentLocation!,
          zoom: 14,
        ),
        markers: markers,
        myLocationEnabled: true,
        onMapCreated: (controller) {
          mapController = controller;
        },
      ),
    );
  }
}
