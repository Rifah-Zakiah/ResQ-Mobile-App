import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:url_launcher/url_launcher.dart';

class VolunteerTaskPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Active Emergency Requests", style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold),)),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('emergency_requests')
        // .where('status', isEqualTo: 'Pending') // Comment this out temporarily to debug
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            print("Stream Error: ${snapshot.error}"); // Debug print
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(child: Text("No active requests right now."));
          }

          return ListView.builder(
            itemCount: snapshot.data!.docs.length,
            itemBuilder: (context, index) {
              var req = snapshot.data!.docs[index];
              var data = req.data() as Map<String, dynamic>;

              return Card(
                margin: EdgeInsets.all(10),
                color: Colors.red.shade50,
                child: ListTile(
                  leading: CircleAvatar(backgroundColor: Colors.red, child: Icon(Icons.priority_high, color: Colors.white)),
                  title: Text(data['request_type'] ?? 'SOS'),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Name: ${data['victim_name']}"),
                      Text("Location: ${data['location_desc']}"),
                      // Handle timestamp safely
                      Text("Time: ${data['timestamp'] != null ? (data['timestamp'] as Timestamp).toDate().toString() : 'Just now'}"),
                      Text("Status: ${data['status']}"), // Show status for debugging
                    ],
                  ),
                  trailing: data['status'] == 'Pending'
                      ? ElevatedButton(
                    onPressed: () => _acceptTask(context, req.id, data['phone']),
                    child: Text("Accept"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green, foregroundColor: Colors.white),
                  )
                      : Icon(Icons.check_circle, color: Colors.green), // Show check if accepted
                ),
              );
            },
          );
        },
      ),
    );
  }

  void _acceptTask(BuildContext context, String docId, String? phone) {
    FirebaseFirestore.instance.collection('emergency_requests').doc(docId).update({
      'status': 'Accepted'
    });

    if (phone != null && phone.isNotEmpty) {
      launchUrl(Uri.parse("tel:$phone"));
    }

    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Task Accepted!")));
  }
}