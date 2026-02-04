import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:travex/features/Products/screens/products_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  GoogleMapController? mapController;
  // Default location (New York City) - will be replaced with user location when available
  LatLng currentLocation = const LatLng(40.7128, -74.0060);
  Set<Marker> markers = {};
  bool hasUserLocation = false;

  @override
  void initState() {
    super.initState();
    _getUserLocation();
  }

  Future<void> _getUserLocation() async {
    try {
      // Check if location services are enabled
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();

      if (!serviceEnabled) {
        // If location services are disabled, just use default location
        _setDefaultMarker();
        return;
      }

      // Check location permissions
      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          // Permission denied, use default location
          _setDefaultMarker();
          return;
        }
      }

      if (permission == LocationPermission.deniedForever) {
        // Permissions are permanently denied, use default location
        _setDefaultMarker();
        return;
      }

      // Get current position
      Position position =
          await Geolocator.getCurrentPosition(
            desiredAccuracy: LocationAccuracy.high,
            timeLimit: const Duration(seconds: 10),
          ).timeout(
            const Duration(seconds: 15),
            onTimeout: () {
              // If timeout, use default location
              _setDefaultMarker();
              throw TimeoutException(
                'Location request timed out',
                const Duration(seconds: 15),
              );
            },
          );

      // Update location with user's actual position
      setState(() {
        currentLocation = LatLng(position.latitude, position.longitude);
        hasUserLocation = true;
        markers = {
          Marker(
            markerId: const MarkerId('userLocation'),
            position: currentLocation,
            infoWindow: const InfoWindow(title: 'Your Location'),
            icon: BitmapDescriptor.defaultMarker,
          ),
        };
      });

      // Move camera to user location
      if (mapController != null) {
        await mapController!.animateCamera(
          CameraUpdate.newLatLngZoom(currentLocation, 15.0),
        );
      }
    } catch (e) {
      // If any error occurs, just use default location
      _setDefaultMarker();
    }
  }

  void _setDefaultMarker() {
    setState(() {
      markers = {
        Marker(
          markerId: const MarkerId('defaultLocation'),
          position: currentLocation,
          infoWindow: const InfoWindow(title: 'Default Location'),
          icon: BitmapDescriptor.defaultMarker,
        ),
      };
    });
  }

  void _onMapCreated(GoogleMapController controller) {
    mapController = controller;
  }

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map Screen'),
        actions: [
         
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductsScreen(),
                  ),
                );
              },
              icon: const Icon(Icons.production_quantity_limits),
            ),
          ),
        ],
      ),
      body: GoogleMap(
        onMapCreated: _onMapCreated,
        initialCameraPosition: CameraPosition(
          target: currentLocation,
          zoom: hasUserLocation ? 15.0 : 10.0,
        ),
        markers: markers,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        compassEnabled: true,
        mapToolbarEnabled: false,
      ),
    );
  }
}
