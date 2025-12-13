import 'package:flutter/material.dart';

class TornadoPage extends StatelessWidget {
  const TornadoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Tornado Emergency Guide',
          style: TextStyle(
            fontFamily: 'PlayfairDisplay',
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        backgroundColor: Colors.white54,
        foregroundColor: Colors.deepPurple,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // --- Top Section with Buttons ---
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.deepPurple.shade100),
              ),
              child: Column(
                children: [
                  const Text(
                    "Quick safety actions and contacts during tornado emergencies.",
                    style: TextStyle(
                      fontFamily: 'Poppins',
                      color: Colors.black87,
                      fontSize: 14,
                    ),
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
                          backgroundColor: Colors.deepPurple.shade100,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                        ),
                        onPressed: () {
                          Navigator.pushNamed(context, '/emergency_contacts');
                        },
                        child: const Text("📞 Emergency",
                            style: TextStyle(fontFamily: 'Poppins')),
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
              "Take Shelter Immediately",
              "Move to a basement, storm cellar, or a small interior room on the lowest floor with no windows.",
              Icons.house,
            ),
            _buildActionCard(
              "Cover Your Head",
              "Protect your head and neck with your arms, pillows, or helmets.",
              Icons.health_and_safety,
            ),
            _buildActionCard(
              "Avoid Windows",
              "Stay away from windows, doors, and outside walls to avoid flying debris.",
              Icons.window,
            ),

            const SizedBox(height: 20),
            _buildSectionTitle("⚠️ Warning Signs & Preparation"),
            _buildInfoCard("Dark or Greenish Clouds",
                "Unusual cloud colors, rotating clouds, or funnel shapes can indicate tornado formation."),
            _buildInfoCard("Loud Roaring Sound",
                "A continuous, loud noise similar to a freight train often signals an approaching tornado."),
            _buildInfoCard("Flying Debris",
                "Debris and strong winds mean you must seek shelter immediately."),
            _buildInfoCard("Have an Emergency Kit",
                "Store food, water, flashlight, first aid, and whistle in your safe room."),
            _buildInfoCard("Know Warning Systems",
                "Stay informed via sirens, alerts, or weather apps for tornado warnings."),

            const SizedBox(height: 20),
            _buildSectionTitle("🚨 During a Tornado"),
            _buildInfoCard("Stay Indoors",
                "Do not try to outrun the tornado. Stay in your shelter until it's over."),
            _buildInfoCard("Avoid Large Rooms",
                "Avoid auditoriums or gymnasiums with wide roofs. These can collapse easily."),
            _buildInfoCard("Protect Pets",
                "Keep pets in carriers or under sturdy furniture beside you."),
            _buildInfoCard("If Outside or in Vehicle",
                "Find a ditch or low-lying area, lie flat, and protect your head. Do not hide under bridges."),
            _buildInfoCard("Keep Listening to Updates",
                "Stay tuned to official alerts and do not leave shelter until all clear."),

            const SizedBox(height: 20),
            _buildSectionTitle("🧍 After a Tornado"),
            _buildInfoCard("Check for Injuries",
                "Provide first aid and seek medical help for the injured."),
            _buildInfoCard("Avoid Damaged Areas",
                "Stay clear of fallen trees, downed power lines, and unstable structures."),
            _buildInfoCard("Turn Off Utilities",
                "Turn off gas, electricity, and water if leaks or damage are suspected."),
            _buildInfoCard("Check on Neighbors",
                "Assist children, elderly, and people with disabilities nearby."),
            _buildInfoCard("Document Damage",
                "Take photos and contact local authorities or insurance companies."),
            _buildInfoCard("Stay Informed",
                "Follow local emergency instructions before moving or returning home."),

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
          color: Colors.deepPurple,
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
        border: Border.all(color: Colors.deepPurple.shade200),
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.1), blurRadius: 4)
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.deepPurple, size: 28),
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
                  color: Colors.deepPurple)),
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
            color: Colors.deepPurple.shade50,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Colors.deepPurple.shade100),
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
