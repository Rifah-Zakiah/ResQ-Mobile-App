import 'package:flutter/material.dart';

class WhatToDoPage extends StatelessWidget {
  const WhatToDoPage({Key? key}) : super(key: key);

  final List<Map<String, String>> disasters = const [
    {
      'title': 'Earthquake',
      'subtitle': 'How to prepare and respond during an earthquake',
      'image': 'assets/images/earthquake.png',
      'route': '/earthquake',
    },
    {
      'title': 'Flood',
      'subtitle': 'Safety measures before, during, and after a flood',
      'image': 'assets/images/floods.png',
      'route': '/flood',
    },
    {
      'title': 'Tornado',
      'subtitle': 'How to identify warnings and find shelter during tornadoes',
      'image': 'assets/images/tornado.png',
      'route': '/tornado',
    },
    {
      'title': 'Fire',
      'subtitle': 'Fire safety and evacuation procedures',
      'image': 'assets/images/fire.png',
      'route': '/fire',
    },
    {
      'title': 'Cyclone',
      'subtitle': 'Preparation and response during cyclones and hurricanes',
      'image': 'assets/images/cyclone.png',
      'route': '/cyclone',
    },
    {
      'title': 'River Erosion',
      'subtitle': 'Understanding risks and management of river erosion',
      'image': 'assets/images/river_erosion.png',
      'route': '/riverErosion',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("What to do?",
          style: TextStyle(fontFamily: 'PlayfairDisplay', color: Colors.brown, fontWeight: FontWeight.bold,),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.face)),
          IconButton(onPressed: () {Navigator.pushNamed(context, '/need_help');}, icon: const Icon(Icons.error_outline, color: Colors.red,)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Learn how to prepare, respond, and stay safe during different types of disasters",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 15, color: Colors.black54, fontFamily: 'Poppins',),
            ),
            const SizedBox(height: 30),
            ...disasters.map((disaster) => _buildDisasterCard(context, disaster)).toList(),
          ],
        ),
      ),
    );
  }

  Widget _buildDisasterCard(BuildContext context, Map<String, String> disaster) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Column(
        children: [
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, disaster['route']!),
            child: ClipOval(
              child: Image.asset(
                disaster['image']!,
                width: 160,
                height: 160,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 8),
          GestureDetector(
            onTap: () => Navigator.pushNamed(context, disaster['route']!),
            child: Text(
              disaster['title']!,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                color: Colors.black87,
                fontFamily: 'PlayfairDisplay',
              ),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            disaster['subtitle']!,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, color: Colors.black54, fontFamily: 'Poppins',),
          ),
        ],
      ),
    );
  }
}
