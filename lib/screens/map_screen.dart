import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

// Google Maps
import 'package:google_maps_flutter/google_maps_flutter.dart' as gmaps;
// OpenStreetMap
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as osm;

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<gmaps.GoogleMapController> _googleController = Completer();
  gmaps.LatLng? _googlePosition;
  osm.LatLng? _osmPosition;

  @override
  void initState() {
    super.initState();
    _getCurrentLocation();
  }

  Future<void> _getCurrentLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }
    if (permission == LocationPermission.deniedForever) return;

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _googlePosition = gmaps.LatLng(position.latitude, position.longitude);
      _osmPosition = osm.LatLng(position.latitude, position.longitude);
    });

    // Move Google Maps camera if controller is ready
    if (_googleController.isCompleted) {
      final gmaps.GoogleMapController controller = await _googleController.future;
      controller.animateCamera(
        gmaps.CameraUpdate.newCameraPosition(
          gmaps.CameraPosition(target: _googlePosition!, zoom: 16),
        ),
      );
    }
  }

  @override
  void dispose() {
    _googleController.future.then((c) => c.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_googlePosition == null || _osmPosition == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Live Location")),
      body: kIsWeb || Platform.isAndroid || Platform.isIOS
          ? _buildGoogleMap()
          : _buildOpenStreetMap(),
      floatingActionButton: FloatingActionButton(
        onPressed: _getCurrentLocation,
        child: const Icon(Icons.my_location),
      ),
    );
  }

  // Google Maps for Mobile & Web
  Widget _buildGoogleMap() {
    return gmaps.GoogleMap(
      mapType: gmaps.MapType.normal,
      initialCameraPosition: gmaps.CameraPosition(
        target: _googlePosition!,
        zoom: 16,
      ),
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      onMapCreated: (gmaps.GoogleMapController controller) {
        if (!_googleController.isCompleted) {
          _googleController.complete(controller);
        }
      },
    );
  }

  // OpenStreetMap for Desktop
  Widget _buildOpenStreetMap() {
    return FlutterMap(
      options: MapOptions(
        initialCenter: _osmPosition!,
        initialZoom: 16,
      ),
      children: [
        TileLayer(
          urlTemplate: "https://tile.openstreetmap.org/{z}/{x}/{y}.png",
          userAgentPackageName: "com.example.suraksha",
        ),
        MarkerLayer(
          markers: [
            Marker(
              point: _osmPosition!,
              width: 40,
              height: 40,
              child: const Icon(Icons.my_location, color: Colors.blue, size: 40),
            ),
          ],
        ),
      ],
    );
  }
}
