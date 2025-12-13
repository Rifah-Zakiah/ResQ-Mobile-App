import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class LocationService {
  // 1. Get Current User GPS Location (No Changes)
  Future<Position?> getUserLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied.');
    }

    return await Geolocator.getCurrentPosition();
  }

  // 2. Convert Text Address to Coordinates (No Changes)
  Future<Position?> getCoordinatesFromAddress(String address) async {
    try {
      final url = Uri.parse(
          'https://nominatim.openstreetmap.org/search?q=$address&format=json&limit=1');

      final response = await http.get(url, headers: {
        'User-Agent': 'ResQ_App_Student_Project',
      });

      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        if (data.isNotEmpty) {
          return Position(
              latitude: double.parse(data[0]['lat']),
              longitude: double.parse(data[0]['lon']),
              timestamp: DateTime.now(),
              accuracy: 0, altitude: 0, heading: 0, speed: 0, speedAccuracy: 0, altitudeAccuracy: 0, headingAccuracy: 0
          );
        }
      }
    } catch (e) {
      print("Geocoding Error: $e");
    }
    return null;
  }

  // --- NEW: Helper to get City Name from Coordinates ---
  Future<String?> getCityFromCoordinates(double lat, double lng) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(lat, lng);
      if (placemarks.isNotEmpty) {
        // Returns 'Dhaka', 'Chittagong', etc.
        return placemarks.first.locality ?? placemarks.first.subAdministrativeArea;
      }
    } catch (e) {
      print("Reverse Geocoding Error: $e");
    }
    return null;
  }

  // 3. SMART SEARCH: Handles GeoPoints AND String Locations
  Future<List<Map<String, dynamic>>> searchNearby({
    required String collection,
    String? type,
    required Position centerPoint,
    double radiusKm = 50.0,
    String? searchQuery, // The user's typed text (can be empty/null for GPS)
  }) async {
    List<Map<String, dynamic>> nearbyItems = [];
    String? normalizedQuery;
    String? detectedCity;

    // A. Prepare Search Terms from User Input
    if (searchQuery != null && searchQuery.isNotEmpty) {
      normalizedQuery = searchQuery.toLowerCase().trim();
    }

    // B. AUTO-DETECT CITY from Coordinates (The Fix!)
    // If we are searching via GPS (centerPoint), let's find out what city we are in.
    detectedCity = await getCityFromCoordinates(centerPoint.latitude, centerPoint.longitude);
    if (detectedCity != null) {
      detectedCity = detectedCity.toLowerCase();
    }

    // C. Query Firestore
    Query query = FirebaseFirestore.instance.collection(collection);
    if (type != null) {
      query = query.where('type', isEqualTo: type);
    }

    QuerySnapshot snapshot = await query.get();

    for (var doc in snapshot.docs) {
      Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
      bool isMatch = false;
      double distance = 0.0;

      // CHECK 1: GeoPoint Location (For Shelters, Police, etc.)
      GeoPoint? itemLoc = data['location'] as GeoPoint?;
      if (itemLoc != null) {
        double distanceInMeters = Geolocator.distanceBetween(
          centerPoint.latitude, centerPoint.longitude,
          itemLoc.latitude, itemLoc.longitude,
        );
        distance = distanceInMeters / 1000;

        if (distance <= radiusKm) {
          isMatch = true;
        }
      }

      // CHECK 2: String Location (For Volunteers like Rifah)
      // If we haven't matched via GPS yet, check the text field against
      // BOTH the typed query AND the detected city name.
      else if (data['assigned_location'] != null) {
        String assigned = data['assigned_location'].toString().toLowerCase();

        // 1. Does it match what the user typed? (e.g. "Mirpur")
        if (normalizedQuery != null && assigned.contains(normalizedQuery)) {
          isMatch = true;
          distance = 0.0;
        }
        // 2. Does it match the GPS city? (e.g. "Dhaka") <--- THIS FIXES IT
        else if (detectedCity != null && assigned.contains(detectedCity)) {
          isMatch = true;
          distance = 0.0;
        }
      }

      if (isMatch) {
        data['distance_km'] = distance;
        data['id'] = doc.id;
        nearbyItems.add(data);
      }
    }

    // Sort: Items with real distance first, then string matches
    nearbyItems.sort((a, b) => a['distance_km'].compareTo(b['distance_km']));
    return nearbyItems;
  }
}