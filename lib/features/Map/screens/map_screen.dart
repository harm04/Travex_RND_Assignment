import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';
import 'package:travex/features/Products/screens/products_screen.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Location instance to handle location services
  Location locationController = Location();
  // Variable to store user's current location
  LatLng? userLocation = null;

  @override
  void initState() {
    super.initState();
    getUsersLocation();
  }

  //function to get user's current location
  Future<void> getUsersLocation() async {
    // Check if location services are enabled and request permission if needed
    bool serviceEnabled;
    PermissionStatus permissionGranted;
    serviceEnabled = await locationController.serviceEnabled();

    if (serviceEnabled) {
      // Request location updates
      serviceEnabled = await locationController.requestService();
    } else {
      return;
    }
    // Check for location permissions
    permissionGranted = await locationController.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      // Request permission
      permissionGranted = await locationController.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        return;
      }
    }
    // Listen to location changes
    locationController.onLocationChanged.listen((LocationData currentLocation) {
      if (currentLocation.latitude != null &&
          currentLocation.longitude != null) {
        // Update the userLocation state with the new coordinates
        setState(() {
          userLocation = LatLng(
            currentLocation.latitude!,
            currentLocation.longitude!,
          );
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Map Screen'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 18.0),
            child: IconButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ProductsScreen();
                    },
                  ),
                );
              },
              icon: Icon(Icons.production_quantity_limits),
            ),
          ),
        ],
      ),
      body: userLocation == null
          ? Center(child: CircularProgressIndicator())
          : GoogleMap(
              initialCameraPosition: CameraPosition(
                target: userLocation!,
                zoom: 15,
              ),
              markers: {
                Marker(
                  markerId: MarkerId("_currentLocation"),
                  icon: BitmapDescriptor.defaultMarker,
                  position: userLocation!,
                ),
              },
            ),
    );
  }
}
