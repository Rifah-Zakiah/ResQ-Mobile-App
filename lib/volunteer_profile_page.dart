import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class VolunteerProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final User? currentUser = FirebaseAuth.instance.currentUser;
    final Color titleColor = Color(0xFF4A3F35);

    if (currentUser == null) {
      Future.microtask(() => Navigator.pushReplacementNamed(context, '/login_options'));
      return Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Volunteer Profile', style: TextStyle(color: Colors.black, fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () async {
              // 1. Sign out from Firebase
              await FirebaseAuth.instance.signOut();

              // 2. Clear stack and go to Login Options Page immediately
              if (context.mounted) {
                Navigator.of(context).pushNamedAndRemoveUntil(
                    '/login_options',
                        (Route<dynamic> route) => false
                );
              }
            },
          )
        ],
      ),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance.collection('volunteers').doc(currentUser.uid).snapshots(),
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
                      CircleAvatar(radius: 50, backgroundColor: Colors.green.shade100, child: Icon(Icons.volunteer_activism, size: 50, color: Colors.green)),
                      SizedBox(height: 10),
                      Text(data['full_name'] ?? 'Unknown', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay', color: titleColor)),
                      Text(data['email'] ?? '', style: TextStyle(fontSize: 16, fontFamily: 'Poppins', color: Colors.grey)),
                      SizedBox(height: 5),
                      Chip(
                        label: Text(data['is_verified'] == true ? "Verified Volunteer" : "Pending Verification", style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.bold),),
                        backgroundColor: data['is_verified'] == true ? Colors.green[100] : Colors.orange[100],
                      )
                    ],
                  ),
                ),
                SizedBox(height: 20),

                // EDIT BUTTON
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/edit_volunteer_profile', arguments: data);
                    },
                    icon: Icon(Icons.edit, color: Colors.white, size: 18),
                    label: Text("Edit Profile", style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: titleColor),
                  ),
                ),


                SizedBox(height: 30),
                Divider(thickness: 2),
                SizedBox(height: 10),

                Text("Volunteer Actions", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green[800], fontFamily: 'PlayfairDisplay')),
                SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/volunteer_tasks'); // New Page
                    },
                    icon: Icon(Icons.list_alt, color: Colors.white),
                    label: Text("View Active SOS Requests", style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                  ),
                ),
                SizedBox(height: 20),

                SizedBox(height: 10),

                Text("Report Zone", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.orange.shade700, fontFamily: 'PlayfairDisplay')),
                SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pushNamed(context, '/volunteer_report');
                    },
                    icon: Icon(Icons.add_location_alt, color: Colors.white),
                    label: Text("Report Safe Zone / Hazard", style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.orange.shade700),
                  ),
                ),
                SizedBox(height: 20),

                _buildSectionHeader("Contact Details"),
                _buildInfoTile("Phone", data['phone']),
                _buildInfoTile("DOB", data['dob']),
                _buildInfoTile("Address", data['address']),

                SizedBox(height: 20),
                _buildSectionHeader("Assignment"),
                _buildInfoTile("Assigned Location", data['assigned_location']),
                _buildInfoTile("Occupation", data['occupation']),

                SizedBox(height: 20),
                _buildSectionHeader("Medical Info"),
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