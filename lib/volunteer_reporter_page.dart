import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:geolocator/geolocator.dart';

class VolunteerReporterPage extends StatefulWidget {
  @override
  _VolunteerReporterPageState createState() => _VolunteerReporterPageState();
}

class _VolunteerReporterPageState extends State<VolunteerReporterPage> {
  final TextEditingController _descController = TextEditingController();
  String _selectedType = 'Safe Zone'; // Default
  bool _isSubmitting = false;

  Future<void> _submitReport() async {
    if (_descController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Please add a description")));
      return;
    }

    setState(() => _isSubmitting = true);

    try {
      // 1. Get Current Location
      Position position = await Geolocator.getCurrentPosition(desiredAccuracy: LocationAccuracy.high);

      // 2. Save to Firestore
      await FirebaseFirestore.instance.collection('safety_markers').add({
        'type': _selectedType, // 'Safe Zone' or 'Hazard'
        'description': _descController.text,
        'location': GeoPoint(position.latitude, position.longitude),
        'timestamp': FieldValue.serverTimestamp(),
        'reported_by': 'Volunteer', // You could add user ID here
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Report Submitted Successfully!")));
      Navigator.pop(context); // Go back

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    } finally {
      setState(() => _isSubmitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Report Safety Status", style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Report a location status for others to see.", style: TextStyle(fontSize: 16, color: Colors.grey[700], fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
            SizedBox(height: 20),

            // Type Selector
            DropdownButtonFormField<String>(
              value: _selectedType,
              items: ['Safe Zone', 'Hazard', 'Road Blocked', 'Flood Level High']
                  .map((label) => DropdownMenuItem(value: label, child: Text(label, style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),)))
                  .toList(),
              onChanged: (value) => setState(() => _selectedType = value!),
              decoration: InputDecoration(
                labelText: "Report Type",
                labelStyle: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // Description
            TextField(
              controller: _descController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: "Description (e.g., 'School is open for shelter')",
                labelStyle: TextStyle(fontFamily: 'Poppins',),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 30),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: _isSubmitting ? null : _submitReport,
                icon: _isSubmitting ? Container(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white)) : Icon(Icons.send, color: Colors.white),
                label: Text(_isSubmitting ? "Submitting..." : "Submit Report", style: TextStyle(fontSize: 18, color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue.shade800),
              ),
            ),
          ],
        ),
      ),
    );
  }
}