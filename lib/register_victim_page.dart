import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart'; // Add this to format the date (optional but recommended)

class RegisterVictimPage extends StatefulWidget {
  @override
  _RegisterVictimPageState createState() => _RegisterVictimPageState();
}

class _RegisterVictimPageState extends State<RegisterVictimPage> {
  // Controllers
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _dobController = TextEditingController(); // <--- NEW
  final TextEditingController _addressController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();
  final TextEditingController _occupationController = TextEditingController();
  final TextEditingController _needsController = TextEditingController();
  final TextEditingController _medicalController = TextEditingController();
  final TextEditingController _bloodController = TextEditingController();
  final TextEditingController _allergiesController = TextEditingController();
  final TextEditingController _chronicController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  // Function to show Date Picker
  Future<void> _selectDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        // Format as mm/dd/yyyy or just convert to string
        _dobController.text = "${picked.month}/${picked.day}/${picked.year}";
      });
    }
  }

  void _register() async {
    try {
      if (_passwordController.text != _confirmPasswordController.text) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Passwords do not match")));
        return;
      }

      // 1. Create User in Auth
      UserCredential userCredential = await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: _emailController.text.trim(),
        password: _passwordController.text.trim(),
      );

      // 2. Save to Firestore
      String uid = userCredential.user!.uid;

      await FirebaseFirestore.instance.collection('victims').doc(uid).set({
        'full_name': _nameController.text,
        'email': _emailController.text,
        'phone': _phoneController.text,
        'dob': _dobController.text, // <--- Saving the Date of Birth
        'address': _addressController.text,
        'current_location': _locationController.text,
        'occupation': _occupationController.text,
        'needed_help': _needsController.text,
        'medical_info': _medicalController.text,
        'blood_group': _bloodController.text,
        'allergies': _allergiesController.text,
        'chronic_disease': _chronicController.text,
        'created_at': DateTime.now(),
        'user_type': 'victim',
      });

      print("✅ Victim Registered: $uid");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Registration Successful!")));
      Navigator.pushNamed(context, '/home');

    } catch (e) {
      print("❌ Error: $e");
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }

  @override
  Widget build(BuildContext context) {
    final Color hintColor = Colors.grey.shade600;
    final Color buttonColor = Color(0xFF705F51);

    return Scaffold(
      appBar: AppBar(
        title: Text('Register as Victim', style: TextStyle(color: Colors.black, fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold)),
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
                Text('Register as a Victim', style: TextStyle(fontFamily: 'PlayfairDisplay', fontSize: 26, fontWeight: FontWeight.bold, color: Color(0xFF4A3F35))),
                SizedBox(height: 32),

                _buildTextField('Full Name', _nameController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Email', _emailController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Contact Number', _phoneController, hintColor),
                SizedBox(height: 20),

                // --- DATE OF BIRTH FIELD ---
                TextField(
                  controller: _dobController,
                  readOnly: true, // User cannot type, must pick from calendar
                  onTap: () => _selectDate(context),
                  decoration: InputDecoration(
                    labelText: 'Date of Birth: mm/dd/yyyy',
                    labelStyle: TextStyle(color: hintColor),
                    suffixIcon: Icon(Icons.calendar_today, color: hintColor),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
                  ),
                ),
                // ---------------------------

                SizedBox(height: 20),
                _buildTextField('Full Address', _addressController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Current Location', _locationController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Occupation', _occupationController, hintColor),
                SizedBox(height: 20),
                _buildTextField('What help do you need?', _needsController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Medical Info', _medicalController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Blood Group', _bloodController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Allergies', _allergiesController, hintColor),
                SizedBox(height: 20),
                _buildTextField('Chronic Disease', _chronicController, hintColor),
                SizedBox(height: 20),

                _buildTextField('Password', _passwordController, hintColor, obscureText: true),
                SizedBox(height: 20),
                _buildTextField('Confirm Password', _confirmPasswordController, hintColor, obscureText: true),
                SizedBox(height: 32),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _register,
                    child: Text('Register', style: TextStyle(color: Colors.white, fontSize: 20, fontFamily: 'Poppins')),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: buttonColor,
                      padding: EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller, Color hintColor, {bool obscureText = false}) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      decoration: InputDecoration(
        labelText: label,
        labelStyle: TextStyle(color: hintColor, fontFamily: 'Poppins'),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.0)),
      ),
    );
  }
}