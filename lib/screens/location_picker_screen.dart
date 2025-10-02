import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class LocationPickerScreen extends StatefulWidget {
  const LocationPickerScreen({super.key});

  @override
  _LocationPickerScreenState createState() => _LocationPickerScreenState();
}

class _LocationPickerScreenState extends State<LocationPickerScreen> {
  LatLng _pickedLocation = LatLng(20.5937, 78.9629);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Pick Event Location")),
      body: Column(
        children: [
          Expanded(
            child: GoogleMap(
              initialCameraPosition: CameraPosition(target: _pickedLocation, zoom: 5),
              onTap: (position) {
                setState(() {
                  _pickedLocation = position;
                });
              },
              markers: {
                Marker(
                  markerId: MarkerId("picked"),
                  position: _pickedLocation,
                  draggable: true,
                  onDragEnd: (newPosition) {
                    setState(() {
                      _pickedLocation = newPosition;
                    });
                  },
                ),
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              child: Text("Select Location"),
              onPressed: () => Navigator.pop(context, _pickedLocation),
            ),
          ),
        ],
      ),
    );
  }
}
