import 'package:flutter/material.dart';

class CycloneGuidePage extends StatelessWidget {
  const CycloneGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'Cyclone Emergency Guide',
          style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Playfairdisplay', color: Colors.blueAccent),
        ),
        backgroundColor: Colors.white54,
        centerTitle: false,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.blueAccent.shade100),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Quick safety guidelines to protect yourself, your family, and property during cyclone and storm emergencies.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.call),
                      label: const Text('Emergency'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blueAccent,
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
              const GuideCard(
                title: 'Stay Informed',
                description:
                'Listen to weather forecasts and alerts from official sources. Follow evacuation orders immediately.',
                icon: Icons.wifi_tethering,
              ),
              const GuideCard(
                title: 'Secure Home',
                description:
                'Close all windows and doors. Reinforce glass with tape or wooden boards.',
                icon: Icons.home_repair_service,
              ),
              const GuideCard(
                title: 'Prepare an Emergency Kit',
                description:
                'Include drinking water, dry food, medicines, flashlight, batteries, and important documents in waterproof bags.',
                icon: Icons.backpack,
              ),

              const SizedBox(height: 20),

              // Warning Signs & Preparation
              const SectionTitle(title: '⚠️ Warning Signs & Preparation'),
              const GuideCard(
                title: 'Monitor Warnings',
                description:
                'Stay updated through radio, TV, or verified online sources for cyclone alerts.',
                icon: Icons.campaign,
              ),
              const GuideCard(
                title: 'Evacuation Plan',
                description:
                'Know the nearest shelter or safe location and plan how to reach it quickly.',
                icon: Icons.map,
              ),
              const GuideCard(
                title: 'Protect Livestock',
                description:
                'Move animals to higher ground or cyclone shelters to ensure their safety.',
                icon: Icons.pets,
              ),
              const GuideCard(
                title: 'Charge Devices',
                description:
                'Charge mobile phones and keep power banks ready for emergency communication.',
                icon: Icons.battery_charging_full,
              ),

              const SizedBox(height: 20),

              // During a Cyclone
              const SectionTitle(title: '🌪️ During a Cyclone'),
              const GuideCard(
                title: 'Stay Indoors',
                description:
                'Stay in the safest room, preferably one without windows. Keep away from glass doors and windows.',
                icon: Icons.house,
              ),
              const GuideCard(
                title: 'Avoid Using Electricals',
                description:
                'Unplug electrical appliances and avoid contact with metal objects or water.',
                icon: Icons.electrical_services,
              ),
              const GuideCard(
                title: 'Do Not Go Outside',
                description:
                'Even if the winds seem to calm down, stay inside until authorities declare it safe.',
                icon: Icons.warning,
              ),
              const GuideCard(
                title: 'Stay Calm & Support Others',
                description:
                'Keep children and elderly people calm. Provide reassurance and stay alert.',
                icon: Icons.people,
              ),

              const SizedBox(height: 20),

              // After a Cyclone
              const SectionTitle(title: '☀️ After a Cyclone'),
              const GuideCard(
                title: 'Wait for Official Notice',
                description:
                'Do not leave shelter until the authorities confirm it’s safe.',
                icon: Icons.announcement,
              ),
              const GuideCard(
                title: 'Avoid Flooded Areas',
                description:
                'Stay away from waterlogged roads and damaged buildings.',
                icon: Icons.water_damage,
              ),
              const GuideCard(
                title: 'Check for Injuries',
                description:
                'Provide first aid and seek medical help for serious injuries.',
                icon: Icons.medical_services,
              ),
              const GuideCard(
                title: 'Inspect Property',
                description:
                'Be cautious of broken glass, exposed wires, and structural damage.',
                icon: Icons.engineering,
              ),
              const GuideCard(
                title: 'Help Neighbors',
                description:
                'Assist the elderly, injured, or those who may need help recovering after the storm.',
                icon: Icons.volunteer_activism,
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
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blue.shade200),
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
            fontFamily: 'Playfairdisplay', color: Colors.blueAccent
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
        leading: Icon(icon, color: Colors.blueAccent),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(description),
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
        color: Colors.blue[50],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Text(
                title,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, fontSize: 14),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 5),
              Text(phone, style: TextStyle(color: Colors.grey[700])),
            ],
          ),
        ),
      ),
    );
  }
}
