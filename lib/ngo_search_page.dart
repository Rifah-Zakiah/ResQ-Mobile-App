import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'services/location_service.dart';
import 'widgets/service_card.dart';
import 'nearby_map_page.dart';

class NgoSearchPage extends StatefulWidget {
  @override
  _NgoSearchPageState createState() => _NgoSearchPageState();
}

class _NgoSearchPageState extends State<NgoSearchPage> {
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
      _results = [];
    });

    try {
      Position? targetPos;

      // 1. Decide: Text Search or GPS?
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
        try {
          targetPos = await _locationService.getUserLocation();
        } catch (e) {
          setState(() {
            _isLoading = false;
            _statusMessage = "GPS Error: $e";
          });
          return;
        }
      }

      // 2. Search Database
      if (targetPos != null) {
        _currentSearchPosition = targetPos;

        List<Map<String, dynamic>> results = await _locationService.searchNearby(
          collection: 'ngo', // <--- Collection Name
          centerPoint: targetPos,
          radiusKm: 500.0,
        );

        setState(() {
          _results = results;
          _isLoading = false;
          _statusMessage = results.isEmpty ? "No NGO helplines found nearby." : "";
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
    final Color themeColor = Colors.purple.shade700; // <--- Theme Color

    return Scaffold(
      appBar: AppBar(title: Text('Find NGO Helplines', style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay', color: themeColor)), foregroundColor: themeColor),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // --- Search Bar ---
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Enter location (e.g. Gulshan)',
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

            // --- Map Button ---
            if (_results.isNotEmpty && _currentSearchPosition != null)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    if (mounted) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => NearbyMapPage(
                            pageTitle: "NGO Helplines Map",
                            collection: "ngo", // <--- Map Collection
                            initialCenter: _currentSearchPosition,
                          ),
                        ),
                      );
                    }
                  },
                  icon: Icon(Icons.map, color: Colors.white),
                  label: Text('View on Map', style: TextStyle(color: Colors.white, fontFamily: 'Poppins',)),
                  style: ElevatedButton.styleFrom(backgroundColor: themeColor),
                ),
              ),

            SizedBox(height: 10),

            // --- Results List ---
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
                    name: data['name'] ?? 'Unknown NGO',
                    address: "Lat: ${data['location'].latitude}", // Or address field if available
                    contact: data['contact'] ?? 'N/A',
                    status: data['hours'] ?? 'Open',
                    distance: data['distance_km'],
                    themeColor: themeColor,
                    icon: Icons.support_agent, // <--- Icon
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