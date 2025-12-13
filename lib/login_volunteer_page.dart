import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class LoginVolunteerPage extends StatefulWidget {
  @override
  _LoginVolunteerPageState createState() => _LoginVolunteerPageState();
}

class _LoginVolunteerPageState extends State<LoginVolunteerPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isLoading = false;

  void _login() async {
    setState(() => _isLoading = true);
    try {
      UserCredential userCredential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      String uid = userCredential.user!.uid;
      // Check specifically in 'volunteers' collection
      DocumentSnapshot userDoc = await FirebaseFirestore.instance.collection('volunteers').doc(uid).get();

      if (userDoc.exists) {
        Navigator.pushReplacementNamed(context, '/volunteer_profile');
      } else {
        await FirebaseAuth.instance.signOut();
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No Volunteer account found.")));
      }

    } on FirebaseAuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? "Login Failed")));
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color titleColor = Color(0xFF4A3F35);
    final Color buttonColor = Color(0xFF705F51);
    final Color hintColor = Colors.grey.shade600;
    final Color linkColor = Colors.blue.shade700;

    return Scaffold(
      appBar: AppBar(
        title: Text('Volunteer Login', style: TextStyle(color: Colors.black, fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        iconTheme: IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      backgroundColor: Colors.grey[50],
      body: Center(
        child: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(24),
            padding: EdgeInsets.all(32),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                Text('Volunteer Login', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: titleColor, fontFamily: 'PlayfairDisplay')),
                SizedBox(height: 32),

                TextField(
                  controller: _emailController,
                  decoration: InputDecoration(
                      labelText: 'Email Address',
                      labelStyle: TextStyle(color: hintColor, fontFamily: 'Poppins'),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))
                  ),
                ),
                SizedBox(height: 20),

                TextField(
                  controller: _passwordController,
                  obscureText: true,
                  decoration: InputDecoration(
                      labelText: 'Password',
                      labelStyle: TextStyle(color: hintColor, fontFamily: 'Poppins'),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0))
                  ),
                ),
                SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isLoading ? null : _login,
                    child: _isLoading
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text('Login', style: TextStyle(fontSize: 16, color: Colors.white, fontFamily: 'Poppins')),
                    style: ElevatedButton.styleFrom(backgroundColor: buttonColor, padding: EdgeInsets.symmetric(vertical: 16)),
                  ),
                ),
                SizedBox(height: 24),

                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/register_volunteer'),
                  child: Text.rich(TextSpan(text: "Don't have an account? ", style: TextStyle(fontFamily: 'Poppins', color: Colors.grey[700]), children: [TextSpan(text: 'Register here', style: TextStyle(color: linkColor, fontWeight: FontWeight.bold))])),
                ),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, '/forgot_password'),
                  child: Text.rich(TextSpan(text: "", style: TextStyle(fontFamily: 'Poppins', color: Colors.grey[700]), children: [TextSpan(text: 'Forgot Password?', style: TextStyle(color: linkColor, fontWeight: FontWeight.bold))])),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}