import 'package:flutter/material.dart';

class RegistrationOptionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Define the colors, keeping them consistent
    final Color victimButtonColor = Color(0xFF705F51); // Dark brown
    final Color volunteerButtonColor = Color(0xFFD3CCC3); // Light beige
    final Color volunteerButtonTextColor = Colors.black.withOpacity(0.7);
    final Color titleColor = Color(0xFF4A3F35); // Dark brown text
    final Color linkColor = Colors.blue.shade700; // Standard link color

    return Scaffold(
      appBar: AppBar(
        title: Text('Register',
          style: TextStyle(fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold, color: Colors.brown,),
        ),
        backgroundColor: Colors.white, // Keep app bar consistent
      ),
      backgroundColor: Colors.grey[50], // Match main app background
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // 1. Title
              Text(
                'Create Your Account',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                  fontFamily: 'PlayfairDisplay',
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Are you a Victim or a Volunteer?',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey[700],
                  fontFamily: 'Poppins',
                ),
              ),
              SizedBox(height: 32),

              // 2. Button Row
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // Victim Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/register_victim');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: victimButtonColor,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Victim',
                      style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Poppins',),
                    ),
                  ),
                  SizedBox(width: 16),

                  // Volunteer Button
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(context, '/register_volunteer');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: volunteerButtonColor,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: Text(
                      'Volunteer',
                      style: TextStyle(fontSize: 16, color: volunteerButtonTextColor, fontFamily: 'Poppins',),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),

              // 3. Log In Link
              TextButton(
                onPressed: () {
                  // Navigate back to the login options page
                  Navigator.pushNamed(context, '/login_options');
                },
                child: Text(
                  'Already have an account? Log In',
                  style: TextStyle(
                    color: linkColor,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}