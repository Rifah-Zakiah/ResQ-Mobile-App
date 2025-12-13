import 'package:flutter/material.dart';

class EarthquakePage extends StatelessWidget {
  const EarthquakePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Earthquake Emergency Guide',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top emergency actions section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.brown.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.brown.shade100),
              ),
              child: Column(
                children: [
                  const Text(
                    "Quick Contacts for Help and Guidance in an Emergency",
                    style: TextStyle(
                        fontFamily: 'Poppins',
                        color: Colors.black87,
                        fontSize: 14),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Color(0xFFD3CCCC),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10)),
                        onPressed: () {
                          Navigator.pushNamed(context, '/emergency_contacts');
                        },
                        child: const Text("📞 Emergency",
                            style: TextStyle(fontFamily: 'Poppins', color: Color(0xFF4A3F35))),
                      ),
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.black87,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10)),
                        onPressed: () {
                          Navigator.pushNamed(context, '/need_help');
                        },
                        child: const Text("⚠️ Disaster Control",
                            style: TextStyle(fontFamily: 'Poppins', color: Colors.white)),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("⚡ Immediate Actions"),
            _buildActionCard(
              "Drop, Cover, Hold",
              "Drop under sturdy furniture, cover your head, and hold on tight until shaking stops.",
              Icons.bolt,
            ),
            _buildActionCard(
              "Find Safe Spot",
              "Stay away from windows, heavy furniture, and outside walls.",
              Icons.home,
            ),
            _buildActionCard(
              "Call for Help",
              "Call 999 if safe and connected after shaking stops.",
              Icons.call,
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("⚠️ Warning Signs & Preparation"),
            _buildInfoCard("Anticipate Quakes",
                "Equip your household with first-aid kits, emergency lights, and extra batteries."),
            _buildInfoCard("Install Alarms",
                "Install mobile earthquake alert apps that provide early warnings."),
            _buildInfoCard("Prepare Drills",
                "Designate safe zones inside your home, and conduct earthquake safety rehearsals."),
            _buildInfoCard("Secure Heavy Items",
                "Anchor shelves, televisions, and heavy furniture to the wall to avoid injuries."),

            const SizedBox(height: 20),
            _buildSectionTitle("🧍 During an Earthquake"),
            _buildInfoCard("Find Shelter (Drop, Cover, Hold)",
                "Drop under sturdy furniture and cover your head. Avoid doorways and exterior walls."),
            _buildInfoCard("Evacuate if Necessary",
                "If outside, move to an open area away from power lines, trees, and buildings."),
            _buildInfoCard("Avoid Staircases",
                "Stay indoors until the shaking stops unless it’s unsafe."),
            _buildInfoCard("Don’t Use Elevators",
                "Use stairs after confirming they are safe for use."),

            const SizedBox(height: 20),
            _buildSectionTitle("🚨 After an Earthquake"),
            _buildInfoCard("Check for Injuries",
                "Give first aid where necessary and call for medical assistance if needed."),
            _buildInfoCard("Check Utilities/Safety",
                "Look for fire, gas leaks, or faulty electrical lines. Shut off power if needed."),
            _buildInfoCard("Turn Off Utilities",
                "If you suspect a gas leak, turn off the main gas valve and open windows."),
            _buildInfoCard("Inspect Home",
                "Check for cracks, water leaks, or damage to your home foundation."),
            _buildInfoCard("Relocate Safely",
                "Move to open grounds or community shelters if your home is damaged."),

            const SizedBox(height: 20),
            _buildSectionTitle("📞 Emergency Contacts"),
            _buildContactGrid(context),
          ],
        ),
      ),
    );
  }

  // --- Section Title ---
  static Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Text(
        title,
        style: const TextStyle(
          fontFamily: 'PlayfairDisplay',
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4A3F35),
        ),
      ),
    );
  }

  // --- Action Card ---
  static Widget _buildActionCard(String title, String desc, IconData icon) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.brown.shade200),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4)
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Color(0xFF4A3F35), size: 30),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        fontFamily: 'PlayfairDisplay',
                        fontWeight: FontWeight.bold,
                        fontSize: 15)),
                const SizedBox(height: 5),
                Text(desc,
                    style: const TextStyle(
                        fontFamily: 'Poppins',
                        fontSize: 13,
                        color: Colors.black87)),
              ],
            ),
          )
        ],
      ),
    );
  }

  // --- Info Card ---
  static Widget _buildInfoCard(String title, String desc) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4)
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: 'PlayfairDisplay',
                  fontSize: 15,
                  color: Colors.brown)),
          const SizedBox(height: 5),
          Text(desc,
              style: const TextStyle(
                  fontFamily: 'Poppins', fontSize: 13, color: Colors.black87)),
        ],
      ),
    );
  }

  // --- Contact Grid ---
  static Widget _buildContactGrid(BuildContext context) {
    final List<Map<String, String>> contacts = [
      {"title": "Emergency Service", "number": "999"},
      {"title": "Disaster Management", "number": "+880-555-RESQ"},
      {"title": "Health Response", "number": "+880-555-MED"},
      {"title": "City Emergency", "number": "+880-555-911"},
      {"title": "Fire Service", "number": "+880-555-FIRE"},
      {"title": "Local NGO", "number": "+880-555-NGO"},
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
            color: Colors.brown.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.brown.shade100),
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
