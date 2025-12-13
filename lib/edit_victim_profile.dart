import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class EditVictimProfile extends StatefulWidget {
  @override
  _EditVictimProfileState createState() => _EditVictimProfileState();
}

class _EditVictimProfileState extends State<EditVictimProfile> {
  final _formKey = GlobalKey<FormState>();

  // Controllers
  late TextEditingController _nameController;
  late TextEditingController _phoneController;
  late TextEditingController _addressController;
  late TextEditingController _locationController;
  late TextEditingController _occupationController;
  late TextEditingController _needsController;
  late TextEditingController _medicalController;
  late TextEditingController _bloodController;
  late TextEditingController _allergiesController;
  late TextEditingController _chronicController;

  bool _isLoading = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Retrieve arguments passed from profile page
    final Map<String, dynamic> data = ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;

    _nameController = TextEditingController(text: data['full_name']);
    _phoneController = TextEditingController(text: data['phone']);
    _addressController = TextEditingController(text: data['address']);
    _locationController = TextEditingController(text: data['current_location']);
    _occupationController = TextEditingController(text: data['occupation']);
    _needsController = TextEditingController(text: data['needed_help']);
    _medicalController = TextEditingController(text: data['medical_info']);
    _bloodController = TextEditingController(text: data['blood_group']);
    _allergiesController = TextEditingController(text: data['allergies']);
    _chronicController = TextEditingController(text: data['chronic_disease']);
  }

  void _updateProfile() async {
    setState(() => _isLoading = true);
    try {
      String uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance.collection('victims').doc(uid).update({
        'full_name': _nameController.text,
        'phone': _phoneController.text,
        'address': _addressController.text,
        'current_location': _locationController.text,
        'occupation': _occupationController.text,
        'needed_help': _needsController.text,
        'medical_info': _medicalController.text,
        'blood_group': _bloodController.text,
        'allergies': _allergiesController.text,
        'chronic_disease': _chronicController.text,
      });

      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Profile Updated!")));
      Navigator.pop(context); // Go back to profile page

    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Error updating: $e")));
    } finally {
      setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Edit Profile", style: TextStyle(color: Colors.black, fontFamily: 'PlayfairDisplay', fontWeight: FontWeight.bold)), backgroundColor: Colors.white, iconTheme: IconThemeData(color: Colors.black)),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildTextField("Full Name", _nameController),
              SizedBox(height: 15),
              _buildTextField("Phone", _phoneController),
              SizedBox(height: 15),
              _buildTextField("Address", _addressController),
              SizedBox(height: 15),
              _buildTextField("Current Location", _locationController),
              SizedBox(height: 15),
              _buildTextField("Occupation", _occupationController),
              SizedBox(height: 15),
              _buildTextField("Needed Help", _needsController),
              SizedBox(height: 15),
              _buildTextField("Medical Info", _medicalController),
              SizedBox(height: 15),
              _buildTextField("Blood Group", _bloodController),
              SizedBox(height: 15),
              _buildTextField("Allergies", _allergiesController),
              SizedBox(height: 15),
              _buildTextField("Chronic Disease", _chronicController),
              SizedBox(height: 30),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _updateProfile,
                  child: _isLoading ? CircularProgressIndicator(color: Colors.white) : Text("Save Changes", style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontSize: 15),),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF705F51),
                    padding: EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(String label, TextEditingController controller) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: OutlineInputBorder(),
      ),
    );
  }
}