import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceCard extends StatelessWidget {
  final String name;
  final String address;
  final String contact;
  final String status; // e.g., "Open", "24/7"
  final double? distance; // Distance in km
  final Color themeColor; // Red for shelter, Blue for police, etc.
  final IconData icon;

  const ServiceCard({
    Key? key,
    required this.name,
    required this.address,
    required this.contact,
    required this.status,
    this.distance,
    required this.themeColor,
    required this.icon,
  }) : super(key: key);

  // Logic to open the phone dialer
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      debugPrint("Could not launch dialer for $phoneNumber");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Icon Box
            Container(
              padding: EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: themeColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: themeColor, size: 28),
            ),
            SizedBox(width: 16),

            // 2. Text Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                      name,
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay')
                  ),
                  if (distance != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4.0),
                      child: Row(
                        children: [
                          Icon(Icons.near_me, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text("${distance!.toStringAsFixed(1)} km away", style: TextStyle(fontSize: 12, color: Colors.grey[700], fontFamily: 'Poppins')),
                        ],
                      ),
                    ),
                  SizedBox(height: 4),
                  Text(
                      address,
                      style: TextStyle(fontSize: 13, color: Colors.black54, fontFamily: 'Poppins'),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis
                  ),
                  SizedBox(height: 6),
                  // Status Badge
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                        color: Colors.grey[100],
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.grey.shade300)
                    ),
                    child: Text(status, style: TextStyle(fontSize: 11, color: Colors.black87, fontWeight: FontWeight.bold)),
                  )
                ],
              ),
            ),

            // 3. Call Button
            IconButton(
              onPressed: () => _makePhoneCall(contact),
              icon: CircleAvatar(
                backgroundColor: Colors.green.shade50,
                radius: 20,
                child: Icon(Icons.phone, color: Colors.green, size: 20),
              ),
            )
          ],
        ),
      ),
    );
  }
}