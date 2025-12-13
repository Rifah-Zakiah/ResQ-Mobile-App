import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'home.dart';
import 'about_page.dart';
import 'emergency_contact.dart';
import 'donate.dart';
import 'what_to_do.dart';
import 'need_help_page.dart';
import 'search_shelter_page.dart';
import 'medical_search_page.dart';
import 'relief_search_page.dart';
import 'fire_service_search_page.dart';
import 'evacuation_search_page.dart';
import 'ngo_search_page.dart';
import 'police_search_page.dart';
import 'login_options_page.dart';
import 'login_volunteer_page.dart';
import 'login_victim_page.dart';
import 'registration_options_page.dart';
import 'register_victim_page.dart';
import 'register_volunteer_page.dart';
import 'earthquake.dart';
import 'flood.dart';
import 'tornado.dart';
import 'fire.dart';
import 'cyclone.dart';
import 'river_erosion.dart';
import 'profile_page.dart';
import 'victim_profile_page.dart';
import 'volunteer_profile_page.dart';
import 'edit_victim_profile.dart';
import 'edit_volunteer_profile.dart';
import 'profile_dispatcher.dart';
import 'database_seeder_v2.dart';
import 'forgot_password_page.dart';
import 'volunteer_task_page.dart';
import 'volunteer_reporter_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ResQ: Chaos To Control',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.red,
        scaffoldBackgroundColor: Colors.grey[50],
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 0,
        ),
      ),
      home: const HomePage(),
      //home: DatabaseSeederV2(),
      // Add routes for navigation
      routes: {
        '/about': (context) => AboutPage(), // Add this route
        '/emergency_contacts': (context) => EmergencyContactPage(),
        '/donate': (context) => DonatePage(),
        '/need_help': (context) => NeedHelpPage(),
        '/shelter': (context) => SearchShelterPage(),
        '/whatToDo': (context) => const WhatToDoPage(),
        '/medical_search': (context) => MedicalSearchPage(),
        '/relief_search': (context) => ReliefSearchPage(),
        '/fire_service': (context) => FireServiceSearchPage(),
        '/evacuation_search': (context) => EvacuationSearchPage(),
        '/ngo_search': (context) => NgoSearchPage(),
        '/police_search': (context) => PoliceSearchPage(),
        '/login_options': (context) => LoginOptionsPage(),
        '/login_volunteer': (context) => LoginVolunteerPage(),
        '/login_victim': (context) => LoginVictimPage(),
        '/registration_options': (context) => RegistrationOptionsPage(),
        '/register_victim': (context) => RegisterVictimPage(),
        '/register_volunteer': (context) => RegisterVolunteerPage(),
        '/earthquake': (context) => EarthquakePage(),
        '/flood': (context) => const FloodPage(),
        '/tornado': (context) => const TornadoPage(),
        '/fire': (context) => const FireGuidePage(),
        '/cyclone': (context) => const CycloneGuidePage(),
        '/riverErosion': (context) => const RiverErosionGuidePage(),
        '/profile': (context) => ProfilePage(),
        '/victim_profile': (context) => VictimProfilePage(),
        '/volunteer_profile': (context) => VolunteerProfilePage(),
        '/edit_victim_profile': (context) => EditVictimProfile(),
        '/edit_volunteer_profile': (context) => EditVolunteerProfile(),
        '/profile_dispatcher': (context) => ProfileDispatcher(),
        '/forgot_password': (context) => ForgotPasswordPage(),
        '/volunteer_tasks': (context) => VolunteerTaskPage(),
        '/volunteer_report': (context) => VolunteerReporterPage(),
      },
    );
  }
}
