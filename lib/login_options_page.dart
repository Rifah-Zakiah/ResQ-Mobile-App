import 'package:flutter/material.dart';

class LoginOptionsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Color victimButtonColor = Color(0xFF705F51);
    final Color volunteerButtonColor = Color(0xFFD3CCC3);
    final Color volunteerButtonTextColor = Colors.black.withOpacity(0.7);
    final Color titleColor = Color(0xFF4A3F35);

    return Scaffold(
      appBar: AppBar(
        title: Text('Login', style: TextStyle(color: Colors.black,fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay')),
        backgroundColor: Colors.white,
        elevation: 0,
        // ADD THIS LEADING BUTTON
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            // Go back to Home Page (or just pop if pushed)
            // If we came here via pushReplacement/pushAndRemoveUntil, pop might not work well.
            // So we explicitly navigate to Home.
            Navigator.pushReplacementNamed(context, '/');
          },
        ),
      ),
      backgroundColor: Colors.grey[50],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Access Your Account',
                style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: titleColor, fontFamily: 'PlayfairDisplay'),
              ),
              SizedBox(height: 32),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/login_victim'),
                    child: Text('Victim', style: TextStyle(fontSize: 16, color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: victimButtonColor,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                  SizedBox(width: 16),
                  ElevatedButton(
                    onPressed: () => Navigator.pushNamed(context, '/login_volunteer'),
                    child: Text('Volunteer', style: TextStyle(fontSize: 16, color: volunteerButtonTextColor, fontWeight: FontWeight.bold, fontFamily: 'Poppins')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: volunteerButtonColor,
                      padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 32),

              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/registration_options'),
                child: Text(
                  'No account? Sign Up',
                  style: TextStyle(color: Colors.grey[700], fontSize: 15, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}