import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey[300],
              backgroundImage: AssetImage('assets/images/ResQlogo.png'),
            ),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "ResQ:",
                  style: TextStyle(
                    color: Colors.brown,
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    fontFamily: 'PlayfairDisplay'
                  ),
                ),
                Text(
                  "Chaos To Control",
                  style: TextStyle(fontSize: 10, color: Colors.grey, fontFamily: 'Poppins', fontStyle: FontStyle.italic,),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.face, color: Colors.black),
            onPressed: () {
              Navigator.pushNamed(context, '/profile_dispatcher');
            },
          ),
          IconButton(
            icon: const Icon(Icons.error_outline, color: Colors.red),
            onPressed: () {Navigator.pushNamed(context, '/need_help');},
          ),
        ],
          foregroundColor: Colors.brown
      ),

      drawer: const AppDrawer(),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Section
            Stack(
              children: [
                Container(
                  height: 220,
                  decoration: const BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage('assets/images/hero_section.jpg'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    height: 220,
                    color: Colors.black.withOpacity(0.7),
                    padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          "When Disaster Strikes, We Respond",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            fontFamily: 'PlayfairDisplay'
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          "Providing immediate response, relief, and coordination during emergencies to help communities recover and rebuild.",
                          textAlign: TextAlign.center,
                          style: TextStyle(color: Colors.white70, fontSize: 13, fontFamily: 'Poppins',),
                        ),
                        const SizedBox(height: 15),
                        ElevatedButton.icon(
                          onPressed: () {
                            Navigator.pushNamed(context, '/need_help');
                          },
                          icon: const Icon(Icons.warning_amber_outlined, color: Colors.white,),
                          label: const Text("I Need Help",
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontFamily: 'Poppins'),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Emergency Services
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Emergency Services",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                    fontFamily: 'PlayfairDisplay',
                ),
              ),
            ),
            const SizedBox(height: 8),

            _buildServiceCard(
              context,
              "Medical Response",
              "Emergency medical services in field and disaster victims, including first-aid treatment and mobile clinics.",
              'assets/images/med_response.png',
              '/medical_search',
            ),
            _buildServiceCard(
              context,
              "Evacuation Support",
              "Safe evacuation transport to nearby shelters in emergency zones.",
              'assets/images/evac_support.png',
              '/evacuation_search',
            ),
            _buildServiceCard(
              context,
              "Supply Distribution",
              "Delivering food, water, and essential items to affected communities.",
              'assets/images/supply.png',
              '/relief_search',
            ),

            const SizedBox(height: 25),

            // Volunteer Section
            _buildVolunteerSection(context),

            const SizedBox(height: 25),

            // Donation Section
            _buildDonationSection(context),

            const SizedBox(height: 25),

            // Community Voices Section
            _buildCommunityVoices(),
          ],
        ),
      ),
    );
  }

  // --- Helper Widgets ---

  static Widget _buildServiceCard(
      BuildContext context, String title, String desc, String imgPath, String routeName) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.grey.withOpacity(0.3), blurRadius: 5),
        ],
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.asset(
              imgPath,
              height: 130,
              width: double.infinity,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 130,
                color: Colors.grey[300],
                child: const Icon(Icons.image, size: 40, color: Colors.white),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    fontFamily: 'PlayfairDisplay',
                    color: Colors.brown,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  desc,
                  style: const TextStyle(
                    fontFamily: 'Poppins',
                    fontSize: 13,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () => Navigator.pushNamed(context, routeName),
                  style: TextButton.styleFrom(foregroundColor: Colors.red),
                  child: const Text(
                    "Learn More",
                    style: TextStyle(fontFamily: 'Poppins'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  static Widget _buildVolunteerSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Make a Difference",
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 20,
              fontFamily: 'PlayfairDisplay',
            ),
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/volunteerbd.jpg',
              errorBuilder: (context, error, stackTrace) => Container(
                height: 150,
                color: Colors.grey[300],
                child: const Icon(Icons.people, size: 50, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Join our volunteer network and help communities recover.",
            style: TextStyle(color: Colors.black, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/register_volunteer');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.brown),
            child: const Text(
              "Become a Volunteer",
              style: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
            ),
          ),
        ],
      ),
    );
  }


  static Widget _buildDonationSection(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Be a Lifesaver",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'PlayfairDisplay')),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(
              'assets/images/donate.png',
              errorBuilder: (context, error, stackTrace) => Container(
                height: 150,
                color: Colors.grey[300],
                child: const Icon(Icons.volunteer_activism,
                    size: 50, color: Colors.white),
              ),
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            "Support our mission—donate today and bring hope to those in need.",
            style: TextStyle(color: Colors.black, fontFamily: 'Poppins'),
          ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/donate');
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text("Donate",
              style: TextStyle(color: Colors.white, fontFamily: 'Poppins'),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _buildCommunityVoices() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Voices from the Community",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22, fontFamily: 'PlayfairDisplay',),
          ),
          SizedBox(height: 4),
          Text(
            "Stories of resilience, recovery, and community support",
            style: TextStyle(color: Colors.brown, fontSize: 13, fontFamily: 'Poppins',),
          ),
          SizedBox(height: 20),

          // Testimonials
          _ReviewCard(
            name: "Jamal Wahid",
            role: "Flood Survivor",
            text:
            "The ResQ team was there for us when we lost everything in the flood. Their immediate response and continued support has been invaluable during our recovery process.",
            imagePath: "assets/images/jamal.png",
          ),
          _ReviewCard(
            name: "Sarah Khan",
            role: "ResQ Volunteer",
            text:
            "As a volunteer with ResQ, I’ve seen firsthand the incredible impact our teams make. The organization’s commitment to helping communities rebuild is truly inspiring.",
            imagePath: "assets/images/sarah.png",
          ),
          _ReviewCard(
            name: "Mohammad Sharif",
            role: "Community Leader",
            text:
            "The disaster preparedness workshops by ResQ gave our community the knowledge and tools we needed to stay safe during the recent wildfire emergency.",
            imagePath: "assets/images/sharif.png",
          ),
        ],
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final String name;
  final String role;
  final String text;
  final String imagePath;

  const _ReviewCard({
    required this.name,
    required this.role,
    required this.text,
    required this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Quotation mark + stars
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Icon(Icons.format_quote, color: Colors.redAccent, size: 26),
              Row(
                children: List.generate(
                  5,
                      (index) =>
                  const Icon(Icons.star, color: Colors.amber, size: 18),
                ),
              ),
            ],
          ),

          const SizedBox(height: 6),
          Text(
            '"$text"',
            style: const TextStyle(
              fontSize: 14.5,
              color: Colors.black87,
              height: 1.4,
              fontFamily: 'Poppins'
            ),
          ),
          const SizedBox(height: 14),

          // Avatar, name and role
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundImage: AssetImage(imagePath),
                onBackgroundImageError: (_, __) {},
              ),
              const SizedBox(width: 10),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 14.5,
                      fontFamily: 'PlayfairDisplay',
                    ),
                  ),
                  Text(
                    role,
                    style: const TextStyle(
                      fontSize: 12.5,
                      color: Colors.black54,
                      fontFamily: 'Poppins',
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.white),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor: Colors.grey[300],
                  backgroundImage: AssetImage('assets/images/ResQlogo.png'),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Text("ResQ:",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18, fontFamily: 'PlayfairDisplay', color: Colors.brown)),
                    Text("Chaos To Control",
                        style: TextStyle(color: Colors.grey, fontSize: 12, fontFamily: 'Poppins', fontStyle: FontStyle.italic,)),
                  ],
                ),
              ],
            ),
          ),
          _buildDrawerItem(Icons.home, 'Home', () => Navigator.pop(context)),
          _buildDrawerItem(Icons.contacts, 'Emergency Contacts', () {
            // Navigate to emergency contacts page
            Navigator.pop(context);
            Navigator.pushNamed(context, '/emergency_contacts'); // Navigate
          }),
          _buildDrawerItem(Icons.night_shelter, 'Shelter', () {
            // Navigate to shelter page
            Navigator.pop(context);
            Navigator.pushNamed(context, '/shelter'); // Navigate
          }),
          _buildDrawerItem(Icons.volunteer_activism, 'Donate', () {
            // Navigate to donate page
            Navigator.pop(context);
            Navigator.pushNamed(context, '/donate'); // Navigate
          }),
          _buildDrawerItem(Icons.help_outline, 'What to do?', () {
            // Navigate to what to do page
            Navigator.pop(context);
            Navigator.pushNamed(context, '/whatToDo');
          }),
          _buildDrawerItem(Icons.groups, 'About Us', () {
            // Navigate to about us page
            Navigator.pop(context);
            Navigator.pushNamed(context, '/about'); // Navigate to the /about route
          }),
          SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                // Handle "Need Help" action
                Navigator.pushNamed(context, '/need_help');
              },
              icon: Icon(Icons.warning_amber, color: Colors.white),
              label: Text('Need Help', style: TextStyle(color: Colors.white, fontFamily: 'Poppins', fontWeight: FontWeight.bold)),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                padding: EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          SizedBox(height: 10),
          _buildDrawerItem(Icons.login, 'Login', () {
            // Handle login action
            Navigator.pop(context);
            Navigator.pushNamed(context, '/login_options'); // Navigate
          }),
        ],
      ),
    );
  }

  Widget _buildDrawerItem(IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Colors.black54),
      title: Text(title, style: TextStyle(fontSize: 16, color: Colors.black87, fontFamily: 'Poppins')),
      onTap: onTap,
    );
  }
}
