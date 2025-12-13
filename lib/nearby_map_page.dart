import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart'; // The free map package
import 'package:latlong2/latlong.dart'; // For LatLng coordinates
import 'package:geolocator/geolocator.dart';
import 'services/location_service.dart';

class NearbyMapPage extends StatefulWidget {
  final String collection;
  final String? type;
  final String pageTitle;
  final Position? initialCenter;

  const NearbyMapPage({
    Key? key,
    required this.collection,
    this.type,
    required this.pageTitle,
    this.initialCenter,
  }) : super(key: key);

  @override
  _NearbyMapPageState createState() => _NearbyMapPageState();
}

class _NearbyMapPageState extends State<NearbyMapPage> {
  final LocationService _locationService = LocationService();
  final MapController _mapController = MapController();

  List<Marker> _markers = [];
  bool _isLoading = true;
  LatLng? _centerPoint;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    try {
      Position centerPos;

      if (widget.initialCenter != null) {
        centerPos = widget.initialCenter!;
      } else {
        try {
          centerPos = await _locationService.getUserLocation() as Position;
        } catch (e) {
          // Default to Dhaka if GPS fails
          centerPos = Position(
              latitude: 23.8103, longitude: 90.4125,
              timestamp: DateTime.now(), accuracy: 0, altitude: 0, heading: 0, speed: 0, speedAccuracy: 0, altitudeAccuracy: 0, headingAccuracy: 0
          );
        }
      }

      _centerPoint = LatLng(centerPos.latitude, centerPos.longitude);

      List<Map<String, dynamic>> results = await _locationService.searchNearby(
        collection: widget.collection,
        type: widget.type,
        centerPoint: centerPos,
        radiusKm: 50.0,
      );

      List<Marker> newMarkers = [];

      // 1. Center Marker (Blue Pin)
      newMarkers.add(
        Marker(
          point: _centerPoint!,
          width: 40,
          height: 40,
          child: Icon(Icons.location_pin, color: Colors.blue, size: 40),
        ),
      );

      // 2. Result Markers (Red/Green/Orange Pins)
      for (var item in results) {
        var loc = item['location']; // Firestore GeoPoint
        if (loc != null) {
          LatLng position = LatLng(loc.latitude, loc.longitude);

          Color color = Colors.red;
          if (widget.collection == 'shelters') color = Colors.green;
          if (widget.collection == 'police') color = Colors.blue;
          if (widget.collection == 'fire_service') color = Colors.deepOrange;
          if (widget.collection == 'medical') color = Colors.red;
          if (widget.collection == 'ngo') color = Colors.purple;
          if (widget.collection == 'relief') color = Colors.lightGreen;
          if (widget.collection == 'evacuation') color = Colors.orange;
          if (widget.collection == 'safety_markers') {
            // Green for safe, Red for hazard
            if (item['type'] == 'Safe Zone') color = Colors.green;
            else color = Colors.red;
          }

          newMarkers.add(
            Marker(
              point: position,
              width: 35,
              height: 35,
              child: GestureDetector(
                onTap: () {
                  // Show details when tapped
                  showModalBottomSheet(
                    context: context,
                    builder: (context) => Container(
                      padding: EdgeInsets.all(16),
                      height: 150,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item['name'] ?? 'Unknown', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text(item['address'] ?? 'No Address'),
                          SizedBox(height: 8),
                          Text("${item['distance_km'].toStringAsFixed(1)} km away"),
                        ],
                      ),
                    ),
                  );
                },
                child: Icon(Icons.location_on, color: color, size: 35),
              ),
            ),
          );
        }
      }

      if (mounted) {
        setState(() {
          _markers = newMarkers;
          _isLoading = false;
        });
      }

    } catch (e) {
      print("Map Error: $e");
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.pageTitle, style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold, color: Colors.brown),)),
      body: _isLoading || _centerPoint == null
          ? Center(child: CircularProgressIndicator())
          : FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: _centerPoint!, // Use the calculated center
          initialZoom: 13.0,
        ),
        children: [
          // Layer 1: The Map Tiles (OpenStreetMap)
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.resq', // Replace with your package name
          ),
          // Layer 2: The Markers
          MarkerLayer(markers: _markers),

          // Layer 3: Attribution (Required by OpenStreetMap)
          RichAttributionWidget(
            attributions: [
              TextSourceAttribution('OpenStreetMap contributors', onTap: () {}),
            ],
          ),
        ],
      ),
    );
  }
}