import 'package:flutter/material.dart';

class FloodPage extends StatelessWidget {
  const FloodPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Flood Emergency Guide',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        backgroundColor: Colors.white54,
        foregroundColor: Colors.blueGrey,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Buttons Section ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blueGrey.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blueGrey.shade100),
              ),
              child: Column(
                children: [
                  const Text(
                    "Quick Contacts for Help and Guidance in a Flood Emergency",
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
                          backgroundColor: Color(0xFFB8D7E1),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                        ),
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
                              horizontal: 14, vertical: 10),
                        ),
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
              "Move to Higher Ground",
              "Quickly move to higher or elevated areas to avoid flooding danger.",
              Icons.height,
            ),
            _buildActionCard(
              "Avoid Flood Waters",
              "Never walk or drive through flood waters. Even shallow water can be dangerous.",
              Icons.water_drop,
            ),
            _buildActionCard(
              "Turn Off Utilities",
              "Switch off gas, electricity, and water before leaving your home.",
              Icons.power_settings_new,
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("⚠️ Warning Signs & Preparation"),
            _buildInfoCard("Have Rainfall Alerts",
                "Anticipate floods and receive early warnings from weather apps."),
            _buildInfoCard("Elevate Electricals",
                "Place electrical panels and switches above possible flood levels."),
            _buildInfoCard("Prepare Emergency Kit",
                "Stock up on clean water, dry food, flashlights, and first-aid materials."),
            _buildInfoCard("Keep Evacuation Routes Ready",
                "Identify and memorize escape routes to higher ground or nearby shelters."),

            const SizedBox(height: 20),
            _buildSectionTitle("🚨 During a Flood"),
            _buildInfoCard("Evacuate if Advised",
                "Follow official evacuation orders. Don’t delay when authorities instruct to move."),
            _buildInfoCard("Avoid Risky Waters",
                "Avoid bridges over fast-moving water and submerged paths."),
            _buildInfoCard("Stay Away from Power Contacts",
                "Avoid electrical lines or metal objects submerged in water."),
            _buildInfoCard("If Trapped in a Building",
                "Move to higher floors or rooftops and signal for help. Do not enter attics without exits."),
            _buildInfoCard("Listen to Authorities",
                "Follow emergency updates and instructions via radio, phone, or local alerts."),

            const SizedBox(height: 20),
            _buildSectionTitle("🧍 After a Flood"),
            _buildInfoCard("Wait for All Clear",
                "Return home only when authorities declare the area safe."),
            _buildInfoCard("Avoid Contaminated Water",
                "Flood water may carry sewage or chemicals. Wear protective gear."),
            _buildInfoCard("Disinfect Supplies",
                "Clean and disinfect all household items and food containers."),
            _buildInfoCard("Check Structural Safety",
                "Inspect your home for cracks or instability before reentering."),
            _buildInfoCard("Document Damage",
                "Take photos for insurance claims and report losses."),
            _buildInfoCard("Watch for Illnesses",
                "Avoid consuming floodwater or contaminated food. Seek medical help if sick."),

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
          color: Colors.blueGrey,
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
        border: Border.all(color: Colors.blueGrey.shade200),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4)
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.blueGrey, size: 28),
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
                  color: Colors.blueGrey)),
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
      {"title": "Disaster Helpline", "number": "1090"},
      {"title": "Flood Information", "number": "+880-555-FLOOD"},
      {"title": "Emergency Medical", "number": "+880-555-MED"},
      {"title": "Local Authority", "number": "+880-555-911"},
      {"title": "Water Rescue", "number": "+880-555-RESQ"},
      {"title": "Relief Services", "number": "+880-555-HELP"},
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
            color: Colors.blueGrey.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.blueGrey.shade100),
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
