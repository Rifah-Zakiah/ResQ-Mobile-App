import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VictimProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final User? currentUser = FirebaseAuth.instance.currentUser;
    final Color titleColor = Color(0xFF4A3F35);

    // Redirect if no user found
    if (currentUser == null) {
      Future.microtask(() => Navigator.pushReplacementNamed(context, '/login_options'));
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('My Profile', style: TextStyle(color: Colors.black, fontFamily: 'PlayfairDisplay')),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
        actions: [
          // LOGOUT BUTTON
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              if (context.mounted) {
                Navigator.of(context).pushNamedAndRemoveUntil('/login_options', (route) => false);
              }
            },
          )
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('victims').doc(currentUser.uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) return Center(child: CircularProgressIndicator());
          if (!snapshot.hasData || !snapshot.data!.exists) return Center(child: Text("Profile not found"));

          var data = snapshot.data!.data() as Map<String, dynamic>;

          return SingleChildScrollView(
            padding: EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      CircleAvatar(radius: 50, backgroundColor: Colors.red.shade100, child: Icon(Icons.person, size: 50, color: Colors.red)),
                      SizedBox(height: 10),
                      Text(data['full_name'] ?? 'Unknown', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay', color: titleColor)),
                      Text(data['email'] ?? '', style: TextStyle(fontSize: 16, fontFamily: 'Poppins', color: Colors.grey)),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // SOS BUTTON (Kept this as it is a critical feature)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => _sendSOS(context, data),
                    //icon: Icon(Icons.sos, size: 24, color: Colors.white),
                    label: Text("SEND SOS ALERT", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ),
                SizedBox(height: 10),

                // EDIT BUTTON
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/edit_victim_profile', arguments: data);
                    },
                    icon: Icon(Icons.edit, size: 18, color: titleColor),
                    label: Text("Edit Profile", style: TextStyle(color: titleColor, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                    style: OutlinedButton.styleFrom(side: BorderSide(color: titleColor)),
                  ),
                ),

                SizedBox(height: 20),
                Divider(),

                _buildSectionHeader("Personal Information"),
                _buildInfoTile("Phone", data['phone']),
                _buildInfoTile("DOB", data['dob']),
                _buildInfoTile("Address", data['address']),
                _buildInfoTile("Current Location", data['current_location']),
                _buildInfoTile("Occupation", data['occupation']),

                SizedBox(height: 20),
                _buildSectionHeader("Emergency Details"),
                _buildInfoTile("Needed Help", data['needed_help']),

                SizedBox(height: 20),
                _buildSectionHeader("Medical Information"),
                _buildInfoTile("Medical Info", data['medical_info']),
                _buildInfoTile("Blood Group", data['blood_group']),
                _buildInfoTile("Allergies", data['allergies']),
                _buildInfoTile("Chronic Disease", data['chronic_disease']),
              ],
            ),
          );
        },
      ),
    );
  }

  // SOS Logic
  void _sendSOS(BuildContext context, Map<String, dynamic> userData) async {
    try {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Sending Alert...")));
      await FirebaseFirestore.instance.collection('emergency_requests').add({
        'victim_id': FirebaseAuth.instance.currentUser!.uid,
        'victim_name': userData['full_name'],
        'phone': userData['phone'],
        'status': 'Pending',
        'request_type': 'General SOS',
        'location_desc': userData['current_location'] ?? 'Unknown',
        'timestamp': FieldValue.serverTimestamp(),
      });
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: Text("SOS Sent!"),
          content: Text("Volunteers in your area have been notified."),
          actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text("OK"))],
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Failed: $e")));
    }
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(title, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay', color: Color(0xFF4A3F35))),
    );
  }

  Widget _buildInfoTile(String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 140, child: Text(label, style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins', color: Colors.grey[700]))),
          Expanded(child: Text(value ?? 'N/A', style: TextStyle(fontFamily: 'Poppins', color: Colors.black87))),
        ],
      ),
    );
  }
}