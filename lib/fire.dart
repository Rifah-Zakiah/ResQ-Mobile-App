import 'package:flutter/material.dart';

class FireGuidePage extends StatelessWidget {
  const FireGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Fire Emergency Guide',
          style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFFBF0615), fontFamily: 'PlayfairDisplay',),
        ),
        backgroundColor: Colors.white54,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.red.shade300),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Quick guide for fire safety and emergency actions to keep you and others safe during a fire.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.call),
                      label: const Text('Emergency'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red[700],
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/emergency_contacts');
                      },
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.warning),
                      label: const Text('Disaster Control'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey[800],
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/need_help');
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Immediate Actions
              const SectionTitle(title: '⚡ Immediate Actions'),
              GuideCard(
                title: 'Raise Alarm',
                description:
                'Shout “Fire!” and activate the nearest fire alarm to alert everyone in the building.',
                icon: Icons.campaign,
              ),
              GuideCard(
                title: 'Evacuate Immediately',
                description:
                'Leave the building immediately through the nearest safe exit — do not use elevators.',
                icon: Icons.directions_run,
              ),
              GuideCard(
                title: 'Assist Others',
                description:
                'Help children, elderly, and differently-abled persons evacuate safely.',
                icon: Icons.volunteer_activism,
              ),

              const SizedBox(height: 20),

              // Prevention & Preparation
              const SectionTitle(title: '🧯 Prevention & Preparation'),
              GuideCard(
                title: 'Install Smoke Alarms',
                description:
                'Ensure smoke alarms are installed on every floor and tested monthly.',
                icon: Icons.alarm_on,
              ),
              GuideCard(
                title: 'Check Electricals',
                description:
                'Avoid overloading circuits and unplug unused appliances.',
                icon: Icons.electrical_services,
              ),
              GuideCard(
                title: 'Keep Extinguishers Ready',
                description:
                'Have fire extinguishers in accessible areas and ensure all family members know how to use them.',
                icon: Icons.fire_extinguisher,
              ),
              GuideCard(
                title: 'Plan Escape Routes',
                description:
                'Know at least two ways to exit each room and practice fire drills regularly.',
                icon: Icons.map,
              ),

              const SizedBox(height: 20),

              // During a Fire
              const SectionTitle(title: '🔥 During a Fire'),
              GuideCard(
                title: 'Stay Low',
                description:
                'If smoke is present, stay low to the ground and crawl to avoid inhaling smoke.',
                icon: Icons.air,
              ),
              GuideCard(
                title: 'Close Doors Behind You',
                description:
                'Close doors as you leave to help contain the fire and slow its spread.',
                icon: Icons.door_front_door,
              ),
              GuideCard(
                title: 'Stop, Drop & Roll',
                description:
                'If your clothes catch fire, stop immediately, drop to the ground, and roll to extinguish the flames.',
                icon: Icons.health_and_safety,
              ),
              GuideCard(
                title: 'Call for Help',
                description:
                'Once safely outside, call the fire department and don’t re-enter until declared safe.',
                icon: Icons.phone,
              ),

              const SizedBox(height: 20),

              // After a Fire
              const SectionTitle(title: '🌤️ After a Fire'),
              GuideCard(
                title: 'Check for Injuries',
                description:
                'Provide first aid and seek medical attention for burns or smoke inhalation.',
                icon: Icons.medical_services,
              ),
              GuideCard(
                title: 'Avoid Re-entering',
                description:
                'Do not go back inside until officials confirm it’s safe to do so.',
                icon: Icons.warning,
              ),
              GuideCard(
                title: 'Document Damage',
                description:
                'Take photos for insurance claims once you’re cleared to re-enter.',
                icon: Icons.photo_camera,
              ),
              GuideCard(
                title: 'Contact Insurance',
                description:
                'Inform your insurance provider and start the claim process.',
                icon: Icons.assignment,
              ),

              const SizedBox(height: 30),

              // Emergency Contacts
              const SectionTitle(title: '📞 Emergency Contacts'),
              _buildContactGrid(context),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
  // --- Contact Grid ---
  static Widget _buildContactGrid(BuildContext context) {
    final List<Map<String, String>> contacts = [
      {"title": "Disaster Helpline", "number": "1090"},
      {"title": "Weather Alerts", "number": "+880-555-TORN"},
      {"title": "Medical Emergency", "number": "+880-555-MED"},
      {"title": "Local Authority", "number": "+880-555-911"},
      {"title": "Rescue Services", "number": "+880-555-RESQ"},
      {"title": "Relief Support", "number": "+880-555-HELP"},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: contacts.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 85,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
      ),
      itemBuilder: (context, index) {
        final c = contacts[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.red.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.red.shade200),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(c['title']!,
                    style: const TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        fontWeight: FontWeight.bold,
                        fontSize: 14)),
                const SizedBox(height: 5),
                Text(c['number']!,
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        color: Colors.black87)),
              ],
            ),
          ),
        );
      },
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 18,
            color: Color(0xFFBF0615), fontFamily: 'PlayfairDisplay'
        ),
      ),
    );
  }
}

class GuideCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const GuideCard({
    required this.title,
    required this.description,
    required this.icon,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Icon(icon, color: Colors.red[700]),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.red, fontFamily: 'PlayfairDisplay')),
        subtitle: Text(description, style: TextStyle(fontFamily: 'Poppins'),),
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final String title;
  final String phone;

  const ContactCard({required this.title, required this.phone, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Card(
        color: Colors.red[50],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text(title,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 5),
              Text(phone, style: TextStyle(color: Colors.grey[700])),
            ],
          ),
        ),
      ),
    );
  }
}

