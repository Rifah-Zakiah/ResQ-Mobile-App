import 'package:flutter/material.dart';

class RiverErosionGuidePage extends StatelessWidget {
  const RiverErosionGuidePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          'River Erosion Guide',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontFamily: 'PlayfairDisplay'),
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
                  color: Colors.teal[50],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.teal.shade100),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    const Text(
                      'Essential safety measures for protecting life and property during and after river erosion disasters.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.call),
                      label: const Text('Emergency'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.teal,
                        foregroundColor: Colors.white,
                      ),
                      onPressed: () {
                        Navigator.pushNamed(context, '/emergency_contacts');
                      },
                    ),
                    const SizedBox(height: 8),
                    ElevatedButton.icon(
                      icon: const Icon(Icons.water_damage),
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
                title: 'Move to Safer Ground',
                description:
                'If erosion begins near your area, immediately evacuate to higher or more stable land.',
                icon: Icons.directions_run,
              ),
              const GuideCard(
                title: 'Alert Neighbors',
                description:
                'Warn nearby households, especially those with elderly or children, to move out of danger zones.',
                icon: Icons.campaign,
              ),
              const GuideCard(
                title: 'Secure Belongings',
                description:
                'Take important documents, medicines, dry food, and essentials with you before evacuating.',
                icon: Icons.backpack,
              ),

              const SizedBox(height: 20),

              // Warning Signs & Preparation
              const SectionTitle(title: '⚠️ Warning Signs & Preparation'),
              const GuideCard(
                title: 'Identify Risk Zones',
                description:
                'Know the riverbanks and areas prone to erosion based on local authority maps and community reports.',
                icon: Icons.map,
              ),
              const GuideCard(
                title: 'Build Away from Riverbanks',
                description:
                'Avoid constructing homes or storing valuables close to the edge of rivers.',
                icon: Icons.construction,
              ),
              const GuideCard(
                title: 'Stay Updated',
                description:
                'Listen to announcements from the Disaster Management Authority during the rainy season.',
                icon: Icons.wifi_tethering,
              ),
              const GuideCard(
                title: 'Prepare Emergency Kit',
                description:
                'Keep food, clean water, torchlights, and first-aid kits in accessible, waterproof containers.',
                icon: Icons.emergency,
              ),

              const SizedBox(height: 20),

              // During Erosion
              const SectionTitle(title: '🌊 During River Erosion'),
              const GuideCard(
                title: 'Evacuate Quickly',
                description:
                'Do not wait for visible cracks to widen. Move immediately if soil movement or slope failure is observed.',
                icon: Icons.warning,
              ),
              const GuideCard(
                title: 'Avoid Riverbanks',
                description:
                'Stay far from the edge of collapsing banks. Avoid unnecessary travel near eroding areas.',
                icon: Icons.do_not_disturb,
              ),
              const GuideCard(
                title: 'Stay Calm & Informed',
                description:
                'Follow official evacuation routes and instructions from local authorities.',
                icon: Icons.info_outline,
              ),

              const SizedBox(height: 20),

              // After Erosion
              const SectionTitle(title: '☀️ After a River Erosion'),
              const GuideCard(
                title: 'Check Safety of Land',
                description:
                'Before returning home, ensure the land is stable and declared safe by local authorities.',
                icon: Icons.home_work,
              ),
              const GuideCard(
                title: 'Avoid Damaged Areas',
                description:
                'Do not walk near collapsed banks or unstable slopes; they may still erode.',
                icon: Icons.dangerous,
              ),
              const GuideCard(
                title: 'Support Community',
                description:
                'Assist others in recovery and share updates about safe shelters and resources.',
                icon: Icons.people_alt,
              ),
              const GuideCard(
                title: 'Seek Relief Aid',
                description:
                'Contact local disaster offices for relief materials, housing, or food assistance.',
                icon: Icons.local_shipping,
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
            color: Colors.teal.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.teal.shade200),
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
          color: Color(0xFF00796B), fontFamily: 'PlayfairDisplay',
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
        leading: Icon(icon, color: Colors.teal),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.teal, fontFamily: 'PlayfairDisplay',)),
        subtitle: Text(description, style: TextStyle(fontFamily: 'Poppins',),),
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
        color: Colors.teal[50],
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
