import 'package:flutter/material.dart';

class EmergencyContactPage extends StatelessWidget {
  const EmergencyContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Emergency Contacts',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            fontFamily: 'PlayfairDisplay',
            color: Colors.brown,
          ),
        ),
        actions: [
          IconButton(onPressed: () {Navigator.pushNamed(context, '/profile_dispatcher');}, icon: const Icon(Icons.face)),
          IconButton(onPressed: () {Navigator.pushNamed(context, '/need_help');}, icon: const Icon(Icons.error_outline, color: Colors.red,)),
        ],
          foregroundColor: Colors.brown
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            const Center(
              child: Column(
                children: [
                  SizedBox(height: 8),
                  Text(
                    'Contacts to receive immediate assistance for communities in need',
                    style: TextStyle(fontSize: 15, color: Colors.black54, fontFamily: 'Poppins',),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 24),
                ],
              ),
            ),

            // Cards Section
            buildContactCard(
              context,
              imagePath: 'assets/images/paramedics.png',
              title: 'Medical Response',
              description:
              'Emergency medical services and first aid for disaster victims, including field hospitals and mobile clinics.',
              onTap: () {
                Navigator.pushNamed(context, '/medical_search');
                // Example navigation
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Medical Response details...')),
                );
              },
            ),
            buildContactCard(
              context,
              imagePath: 'assets/images/fire.png',
              title: 'Fire Service',
              description:
              'Rapid-response emergency fire service safeguarding lives and property during disasters, 24/7 without delay.',
              onTap: () {
                Navigator.pushNamed(context, '/fire_service');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Fire Service details...')),
                );
              },
            ),
            buildContactCard(
              context,
              imagePath: 'assets/images/police.png',
              title: 'Police',
              description:
              'Dedicated emergency police service ensuring safety, order, and swift response during disaster situations, anytime.',
              onTap: () {
                Navigator.pushNamed(context, '/police_search');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Police details...')),
                );
              },
            ),
            buildContactCard(
              context,
              imagePath: 'assets/images/ngo.png',
              title: 'NGO Helplines',
              description:
              'NGOs deliver rapid relief, resources, and compassionate support to communities affected during disasters.',
              onTap: () {
                Navigator.pushNamed(context, '/ngo_search');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening NGO Helplines details...')),
                );
              },
            ),
            buildContactCard(
              context,
              imagePath: 'assets/images/evac_support.png',
              title: 'Evacuation Support',
              description:
              'Coordinated evacuation operations to safely relocate communities from disaster zones to secure shelters.',
              onTap: () {
                Navigator.pushNamed(context, '/evacuation_search');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Evacuation Support details...')),
                );
              },
            ),
            buildContactCard(
              context,
              imagePath: 'assets/images/supply.png',
              title: 'Supply Distribution',
              description:
              'Essential supplies including food, water, blankets, and hygiene kits delivered to affected communities.',
              onTap: () {
                Navigator.pushNamed(context, '/relief_search');
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Opening Supply Distribution details...')),
                );
              },
            ),

            const SizedBox(height: 40),
            const Divider(thickness: 1),
            const SizedBox(height: 20),

          ],
        ),
      ),
    );
  }

  // Helper widget for contact cards
  Widget buildContactCard(
      BuildContext context, {
        required String imagePath,
        required String title,
        required String description,
        required VoidCallback onTap,
      }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius:
            const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              height: 160,
              width: double.infinity,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay',)),
                const SizedBox(height: 8),
                Text(description,
                    style: const TextStyle(color: Colors.black87, height: 1.4, fontFamily: 'Poppins',)),
                const SizedBox(height: 10),

                // Tappable "Learn More"
                InkWell(
                  onTap: onTap,
                  borderRadius: BorderRadius.circular(6),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: const [
                      Text(
                        'Learn More',
                        style: TextStyle(
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                          fontFamily: 'Poppins',
                        ),
                      ),
                      SizedBox(width: 4),
                      Icon(Icons.arrow_right_alt, color: Colors.blueAccent),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
