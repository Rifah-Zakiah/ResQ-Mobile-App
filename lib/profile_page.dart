import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Colors for the page
    final Color titleColor = Color(0xFF4A3F35); // Dark brown
    final Color primaryColor = Theme.of(context).primaryColor; // Red

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'My Profile',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay', // Heading font
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      backgroundColor: Colors.grey[50],
      body: SingleChildScrollView(
        child: Column(
          children: [
            // 1. Profile Header
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 24),
              color: Colors.white,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    backgroundColor: primaryColor.withOpacity(0.1),
                    child: Icon(
                      Icons.person,
                      size: 60,
                      color: primaryColor,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Rifah Zakiah', // Dummy Name
                    style: TextStyle(
                      fontFamily: 'PlayfairDisplay', // Heading font
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: titleColor,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Volunteer ID: V-12945', // Dummy ID
                    style: TextStyle(
                      fontFamily: 'Poppins', // Body font
                      fontSize: 16,
                      color: Colors.grey[700],
                    ),
                  ),
                  SizedBox(height: 12),
                  Chip(
                    label: Text(
                      'Active - On Standby',
                      style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.green[800],
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    backgroundColor: Colors.green[100],
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // 2. Profile Details
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSectionHeader('Contact Information', titleColor),
                  SizedBox(height: 8),
                  _buildInfoTile(
                    icon: Icons.email_outlined,
                    title: 'Email',
                    subtitle: 'rifah@volunteer.resq.org',
                    primaryColor: primaryColor,
                  ),
                  _buildInfoTile(
                    icon: Icons.phone_outlined,
                    title: 'Contact Number',
                    subtitle: '01887371212',
                    primaryColor: primaryColor,
                  ),
                  SizedBox(height: 24),

                  _buildSectionHeader('Volunteer Details', titleColor),
                  SizedBox(height: 8),
                  _buildInfoTile(
                    icon: Icons.location_on_outlined,
                    title: 'Assigned Location',
                    subtitle: 'Rangpur, Central City',
                    primaryColor: primaryColor,
                  ),
                  _buildInfoTile(
                    icon: Icons.star_outline,
                    title: 'Skills',
                    subtitle: 'First Aid, Search & Rescue Trainee, Logistics',
                    primaryColor: primaryColor,
                  ),
                  SizedBox(height: 24),

                  _buildSectionHeader('Medical Information', titleColor),
                  SizedBox(height: 8),
                  _buildInfoTile(
                    icon: Icons.bloodtype_outlined,
                    title: 'Blood Group',
                    subtitle: 'B+ (Positive)',
                    primaryColor: primaryColor,
                  ),
                  _buildInfoTile(
                    icon: Icons.medical_information_outlined,
                    title: 'Allergies',
                    subtitle: 'None',
                    primaryColor: primaryColor,
                  ),
                  SizedBox(height: 32),

                  // 3. Edit Profile Button
                  Center(
                    child: ElevatedButton(
                      onPressed: () {
                        // TODO: Navigate to an "Edit Profile" page
                      },
                      child: Text(
                        'Edit Profile',
                        style: TextStyle(fontFamily: 'Poppins', fontWeight: FontWeight.w600),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: titleColor,
                        foregroundColor: Colors.white,
                        padding: EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                      ),
                    ),
                  ),
                  SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Helper for Section Headers
  Widget _buildSectionHeader(String title, Color titleColor) {
    return Text(
      title,
      style: TextStyle(
        fontFamily: 'PlayfairDisplay', // Heading font
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: titleColor,
      ),
    );
  }

  // Helper for info list tiles
  Widget _buildInfoTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color primaryColor,
  }) {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      margin: EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: primaryColor),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: 'Poppins', // Body font
            fontSize: 14,
            color: Colors.grey[600],
          ),
        ),
        subtitle: Text(
          subtitle,
          style: TextStyle(
            fontFamily: 'Poppins', // Body font
            fontSize: 16,
            fontWeight: FontWeight.w600, // SemiBold
            color: Colors.black87,
          ),
        ),
      ),
    );
  }
}