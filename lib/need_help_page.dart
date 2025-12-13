import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'services/location_service.dart';
import 'widgets/service_card.dart';
import 'nearby_map_page.dart';

class NeedHelpPage extends StatefulWidget {
  @override
  _NeedHelpPageState createState() => _NeedHelpPageState();
}

class _NeedHelpPageState extends State<NeedHelpPage> with SingleTickerProviderStateMixin {
  final LocationService _locationService = LocationService();
  final TextEditingController _searchController = TextEditingController();

  // State variables
  bool _isLoading = false;
  String _statusMessage = "Enter location or use GPS to scan area.";
  Position? _currentSearchPosition;

  // Result Lists for all 8 categories
  List<Map<String, dynamic>> _medicalList = [];
  List<Map<String, dynamic>> _policeList = [];
  List<Map<String, dynamic>> _fireList = [];
  List<Map<String, dynamic>> _volunteerList = [];
  List<Map<String, dynamic>> _shelterList = [];
  List<Map<String, dynamic>> _ngoList = [];
  List<Map<String, dynamic>> _evacuationList = [];
  List<Map<String, dynamic>> _reliefList = [];

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 8, vsync: this);
  }

  void _performSearch() async {
    setState(() {
      _isLoading = true;
      _statusMessage = "Scanning area...";
      _medicalList = [];
      _policeList = [];
      _fireList = [];
      _volunteerList = [];
      _shelterList = [];
      _ngoList = [];
      _evacuationList = [];
      _reliefList = [];
    });

    try {
      Position? targetPos;

      // 1. Get Location (Text or GPS)
      if (_searchController.text.trim().isNotEmpty) {
        targetPos = await _locationService.getCoordinatesFromAddress(_searchController.text);
        if (targetPos == null) {
          if (mounted) setState(() { _isLoading = false; _statusMessage = "Location not found."; });
          return;
        }
      } else {
        try {
          targetPos = await _locationService.getUserLocation();
        } catch (e) {
          if (mounted) setState(() { _isLoading = false; _statusMessage = "GPS Error: $e"; });
          return;
        }
      }

      if (targetPos != null) {
        _currentSearchPosition = targetPos;

        // capture the text (empty if GPS was used, but that's fine now because LocationService handles it)
        String queryText = _searchController.text;

        // 2. Run Parallel Queries for ALL collections
        // passing searchQuery allows the service to match text-based locations like "Mirpur, Dhaka"
        final results = await Future.wait([
          _locationService.searchNearby(collection: 'medical', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'police', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'fire_service', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'volunteers', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText), // <--- Will find Rifah
          _locationService.searchNearby(collection: 'shelters', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'ngo', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'evacuation', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
          _locationService.searchNearby(collection: 'relief', centerPoint: targetPos, radiusKm: 50.0, searchQuery: queryText),
        ]);

        if (mounted) {
          setState(() {
            _medicalList = results[0];
            _policeList = results[1];
            _fireList = results[2];
            _volunteerList = results[3];
            _shelterList = results[4];
            _ngoList = results[5];
            _evacuationList = results[6];
            _reliefList = results[7];
            _isLoading = false;
            _statusMessage = "";
          });
        }
      }
    } catch (e) {
      print("Search Error: $e");
      if (mounted) setState(() { _isLoading = false; _statusMessage = "Error: $e"; });
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = Colors.red;

    return Scaffold(
      appBar: AppBar(title: Text('Emergency Dashboard', style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold, color: Color(0xFFBF0615)),), foregroundColor: Color(0xFFBF0615)),
      body: Column(
        children: [
          // --- Top Section: Search ---
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Enter location (e.g. Dhanmondi)',
                hintStyle: TextStyle(fontFamily: 'Poppins'),
                prefixIcon: IconButton(
                  icon: Icon(Icons.my_location, color: primaryColor),
                  onPressed: () { _searchController.clear(); _performSearch(); },
                ),
                suffixIcon: IconButton(
                  icon: Icon(Icons.search, color: primaryColor),
                  onPressed: _performSearch,
                ),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
              onSubmitted: (_) => _performSearch(),
            ),
          ),

          // --- Stats Grid (Scrollable Row) ---
          if (!_isLoading && _currentSearchPosition != null)
            Container(
              height: 90,
              margin: EdgeInsets.only(bottom: 10),
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildStatCard("Medical", _medicalList.length, Icons.medical_services, Colors.red),
                  SizedBox(width: 8),
                  _buildStatCard("Police", _policeList.length, Icons.local_police, Colors.blue),
                  SizedBox(width: 8),
                  _buildStatCard("Fire", _fireList.length, Icons.local_fire_department, Colors.orange),
                  SizedBox(width: 8),
                  _buildStatCard("Volunteers", _volunteerList.length, Icons.volunteer_activism, Colors.teal),
                  SizedBox(width: 8),
                  _buildStatCard("Shelter", _shelterList.length, Icons.night_shelter, Colors.purple),
                  SizedBox(width: 8),
                  _buildStatCard("NGO", _ngoList.length, Icons.support_agent, Colors.indigo),
                  SizedBox(width: 8),
                  _buildStatCard("Evac", _evacuationList.length, Icons.directions_run, Colors.amber.shade800),
                  SizedBox(width: 8),
                  _buildStatCard("Relief", _reliefList.length, Icons.inventory_2, Colors.green),
                ],
              ),
            ),

          // --- Map Button ---
          if (_currentSearchPosition != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => NearbyMapPage(
                          pageTitle: "Emergency Services Map",
                          collection: "emergency_services",
                          initialCenter: _currentSearchPosition,
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.map, color: Colors.white),
                  label: Text('View Services on Map', style: TextStyle(color: Colors.white, fontFamily: 'Poppins',)),
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade800),
                ),
              ),
            ),

          SizedBox(height: 10),

          // --- Tabs for Categories ---
          Container(
            color: Colors.grey[50],
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: Colors.black,
              unselectedLabelColor: Colors.grey,
              indicatorColor: primaryColor,
              labelStyle: TextStyle(
                fontFamily: 'PlayfairDisplay', // Your custom font
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
              unselectedLabelStyle: TextStyle(
                fontFamily: 'PlayfairDisplay', // Your custom font
                fontWeight: FontWeight.normal,
                fontSize: 14,
              ),
              tabs: [
                Tab(icon: Icon(Icons.medical_services), text: "Medical"),
                Tab(icon: Icon(Icons.local_police), text: "Police"),
                Tab(icon: Icon(Icons.local_fire_department), text: "Fire"),
                Tab(icon: Icon(Icons.volunteer_activism), text: "Volunteers"),
                Tab(icon: Icon(Icons.night_shelter), text: "Shelters"),
                Tab(icon: Icon(Icons.support_agent), text: "NGOs"),
                Tab(icon: Icon(Icons.directions_run), text: "Evac"),
                Tab(icon: Icon(Icons.inventory_2), text: "Relief"),
              ],
            ),
          ),

          // --- Results List (Tab View) ---
          Expanded(
            child: _isLoading
                ? Center(child: CircularProgressIndicator())
                : _currentSearchPosition == null
                ? Center(child: Text(_statusMessage, style: TextStyle(color: Colors.grey)))
                : TabBarView(
              controller: _tabController,
              children: [
                _buildList(_medicalList, Colors.red, Icons.medical_services),
                _buildList(_policeList, Colors.blue, Icons.local_police),
                _buildList(_fireList, Colors.orange, Icons.local_fire_department),
                _buildList(_volunteerList, Colors.teal, Icons.volunteer_activism),
                _buildList(_shelterList, Colors.purple, Icons.night_shelter),
                _buildList(_ngoList, Colors.indigo, Icons.support_agent),
                _buildList(_evacuationList, Colors.amber.shade800, Icons.directions_run),
                _buildList(_reliefList, Colors.green, Icons.inventory_2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, int count, IconData icon, Color color) {
    return Container(
      width: 80,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 24),
          SizedBox(height: 4),
          Text("$count", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: color, fontFamily: 'Poppins')),
          Text(label, style: TextStyle(fontSize: 10, color: Colors.black54), textAlign: TextAlign.center),
        ],
      ),
    );
  }

  Widget _buildList(List<Map<String, dynamic>> items, Color color, IconData icon) {
    if (items.isEmpty) {
      return Center(child: Text("No services found in this category.", style: TextStyle(color: Colors.grey)));
    }
    return ListView.builder(
      padding: EdgeInsets.all(8),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final data = items[index];

        String name = data['name'] ?? data['full_name'] ?? data['distributor'] ?? data['type'] ?? 'Unknown';
        String contact = data['contact'] ?? data['phone'] ?? data['contact_no'] ?? 'N/A';
        String status = data['status'] ?? data['hours'] ?? data['quantity'] ?? (data['is_verified'] == true ? 'Verified' : 'Active');

        return ServiceCard(
          name: name,
          address: "Lat: ${data['location']?.latitude ?? '?'}",
          contact: contact,
          status: status,
          distance: data['distance_km'],
          themeColor: color,
          icon: icon,
        );
      },
    );
  }
}