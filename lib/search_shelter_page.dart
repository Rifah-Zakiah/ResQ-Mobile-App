import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'services/location_service.dart';
import 'widgets/service_card.dart';
import 'nearby_map_page.dart';

class SearchShelterPage extends StatefulWidget {
  @override
  _SearchShelterPageState createState() => _SearchShelterPageState();
}

class _SearchShelterPageState extends State<SearchShelterPage> {
  final LocationService _locationService = LocationService();
  final TextEditingController _searchController = TextEditingController();

  List<Map<String, dynamic>> _results = [];
  bool _isLoading = false;
  String _statusMessage = "Enter a location or tap the GPS icon.";
  Position? _currentSearchPosition;

  void _performSearch() async {
    setState(() {
      _isLoading = true;
      _statusMessage = "Searching...";
      _results = []; // Clear old results
    });

    try {
      Position? targetPos;

      if (_searchController.text.trim().isNotEmpty) {
        targetPos = await _locationService.getCoordinatesFromAddress(_searchController.text);
        if (targetPos == null) {
          setState(() {
            _isLoading = false;
            _statusMessage = "Could not find location: '${_searchController.text}'";
          });
          return;
        }
      } else {
        targetPos = await _locationService.getUserLocation();
      }

      if (targetPos != null) {
        // Save the position for the map button
        _currentSearchPosition = targetPos;

        List<Map<String, dynamic>> results = await _locationService.searchNearby(
          collection: 'shelters',
          centerPoint: targetPos,
          radiusKm: 500.0,
        );

        setState(() {
          _results = results;
          _isLoading = false;
          _statusMessage = results.isEmpty ? "No shelters found nearby." : "";
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _statusMessage = "Error: $e";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color themeColor = Colors.red;

    return Scaffold(
      appBar: AppBar(title: Text('Find Shelters', style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Enter location (e.g. Chittagong)',
                hintStyle: TextStyle(fontFamily: 'Poppins'),
                prefixIcon: IconButton(
                  icon: Icon(Icons.my_location, color: themeColor),
                  tooltip: "Use GPS",
                  onPressed: () {
                    _searchController.clear();
                    _performSearch();
                  },
                ),
                suffixIcon: IconButton(
                  icon: Icon(Icons.search, color: themeColor),
                  onPressed: _performSearch,
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
              ),
              onSubmitted: (_) => _performSearch(),
            ),
            SizedBox(height: 10),

            // BUTTON ONLY SHOWS IF WE HAVE DATA
            if (_results.isNotEmpty && _currentSearchPosition != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NearbyMapPage(
                          pageTitle: "Shelters Map",
                          collection: "shelters",
                          initialCenter: _currentSearchPosition, // Safely passing the point
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.map, color: Colors.white),
                  label: Text('View on Map', style: TextStyle(color: Colors.white, fontFamily: 'Poppins',)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade800),
                ),
              ),

            SizedBox(height: 10),

            Expanded(
              child: _isLoading
                  ? Center(child: CircularProgressIndicator())
                  : _results.isEmpty
                  ? Center(child: Text(_statusMessage, style: TextStyle(color: Colors.grey)))
                  : ListView.builder(
                itemCount: _results.length,
                itemBuilder: (context, index) {
                  final data = _results[index];
                  return ServiceCard(
                    name: data['name'] ?? 'Unknown',
                    address: data['address'] ?? 'Lat: ${data['location'].latitude}',
                    contact: data['contact'] ?? 'N/A',
                    status: data['status'] ?? 'Unknown',
                    distance: data['distance_km'],
                    themeColor: themeColor,
                    icon: Icons.night_shelter,
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}