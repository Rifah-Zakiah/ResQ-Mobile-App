import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'login_options_page.dart';
import 'victim_profile_page.dart';
import 'volunteer_profile_page.dart';

class ProfileDispatcher extends StatefulWidget {
  @override
  _ProfileDispatcherState createState() => _ProfileDispatcherState();
}

class _ProfileDispatcherState extends State<ProfileDispatcher> {
  bool _isLoading = true;
  Widget? _targetPage;

  @override
  void initState() {
    super.initState();
    _checkLoginStatus();
  }

  void _checkLoginStatus() async {
    User? user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      // 1. Not logged in? Go to Login Options
      setState(() {
        _targetPage = LoginOptionsPage();
        _isLoading = false;
      });
    } else {
      // 2. Logged in? Check Database for Role
      try {
        // Check Victims collection first
        DocumentSnapshot victimDoc = await FirebaseFirestore.instance
            .collection('victims')
            .doc(user.uid)
            .get();

        if (victimDoc.exists) {
          setState(() {
            _targetPage = VictimProfilePage();
            _isLoading = false;
          });
          return;
        }

        // Check Volunteers collection next
        DocumentSnapshot volunteerDoc = await FirebaseFirestore.instance
            .collection('volunteers')
            .doc(user.uid)
            .get();

        if (volunteerDoc.exists) {
          setState(() {
            _targetPage = VolunteerProfilePage();
            _isLoading = false;
          });
          return;
        }

        // 3. Logged in but no profile found? (Rare edge case)
        // Sign them out and show login options
        await FirebaseAuth.instance.signOut();
        setState(() {
          _targetPage = LoginOptionsPage();
          _isLoading = false;
        });

      } catch (e) {
        // Error fetching data
        print("Error checking role: $e");
        setState(() {
          _targetPage = LoginOptionsPage(); // Default to login on error
          _isLoading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: Colors.white,
        body: Center(child: CircularProgressIndicator(color: Colors.red)),
      );
    }
    return _targetPage!;
  }
}