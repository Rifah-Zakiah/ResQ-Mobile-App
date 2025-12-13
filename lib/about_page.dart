import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import 'package:fl_chart/fl_chart.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("About Us",
          style: TextStyle(fontFamily: 'PlayfairDisplay', fontSize: 20, color: Colors.brown, fontWeight: FontWeight.bold,),
        ),
        backgroundColor: Colors.white70,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            _sectionTitle("Control to Chaos"),
            _sectionText(
              "In the face of disasters, ResQ transforms chaos into control through strategic planning, rapid deployment, and coordinated response efforts. Our approach is built on decades of experience responding to natural disasters in Bangladesh and beyond.",
            ),
            _sectionText(
              "By implementing systematic practices and utilizing local knowledge, we deliver data-driven methodologies to bring order to the most challenging disaster situations, ensuring communities receive timely and efficient assistance when they need it most.",
            ),
            _sectionText(
              "Our vision works tirelessly to establish command centers, coordinate aid distribution, and deploy resources where they’re needed the most — turning the uncertainty of disaster into a structured path toward recovery and resilience.",
            ),

            const SizedBox(height: 30),
            _sectionTitle("Our Motto"),
            const Text(
              "\"Restoring Hope, Rebuilding Lives\"",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontStyle: FontStyle.italic,
                fontWeight: FontWeight.bold,
                fontSize: 16,
                fontFamily: 'Poppins',
                color: Colors.brown,
              ),
            ),
            const SizedBox(height: 10),
            _sectionText(
              "This guiding principle drives everything we do at ResQ. We believe effective disaster management goes beyond response and immediate relief — it’s about restoring a sense of hope and building the foundation for communities to thrive again.",
            ),

            const SizedBox(height: 30),
            _sectionTitle("Our Work"),
            _sectionText(
              "ResQ’s disaster management approach encompasses four interconnected phases: preparedness, response, recovery, and mitigation. Our service in Bangladesh has been particularly impactful, where we’ve responded to cyclones, floods, and landslides that regularly affect coastal and low-lying areas.",
            ),
            _sectionText(
              "We conduct regular training for local communities on early warning systems, evacuation procedures, and personal first aid. During disasters, our emergency teams provide immediate medical assistance, temporary shelter, clean water, and food supplies.",
            ),
            _sectionText(
              "Our long-term recovery programs help rebuild infrastructure, restore livelihoods, and strengthen community resilience. We also work closely with local governments by continuing flood-resistant housing, developing sustainable water management systems, and establishing community-based disaster management committees.",
            ),

            const SizedBox(height: 40),
            _sectionTitle("Impact on Relief Management"),
            Image.asset('assets/images/flood.png'),
            const SizedBox(height: 20),
            const Text(
              "Emergency Response Efficiency",
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20, fontFamily: 'PlayfairDisplay',),
            ),
            const SizedBox(height: 10),

            CircularPercentIndicator(
              radius: 60,
              lineWidth: 10,
              percent: 0.85,
              center: const Text("85%"),
              progressColor: Colors.redAccent,
              backgroundColor: Colors.grey[200]!,
              circularStrokeCap: CircularStrokeCap.round,
            ),
            const SizedBox(height: 10),
            const Text(
              "Reduction in response time since 2018",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13, color: Colors.black54, fontFamily: 'Poppins'),
            ),

            const SizedBox(height: 40),
            _sectionTitle("Community Resilience"),
            const Text(
              "Communities with disaster preparedness training",
              style: TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Poppins',),
            ),
            const SizedBox(height: 10),
            SizedBox(height: 200, child: _buildBarChart()),
            const SizedBox(height: 20),
            Image.asset('assets/images/community.png'),

            const SizedBox(height: 40),
            _sectionTitle("Recovery Success Rate"),
            _recoveryItem("Housing", 0.90),
            _recoveryItem("Livelihood", 0.75),
            _recoveryItem("Infrastructure", 0.60),
            const SizedBox(height: 10),
            const Text(
              "Recovery achievements in past 5 years",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.black54, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Image.asset('assets/images/rebuilt.png'),
          ],
        ),
      ),
    );
  }

  static Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
          fontFamily: 'PlayfairDisplay',
          color: Color(0xFF3E2723),
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  static Widget _sectionText(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Text(
        text,
        textAlign: TextAlign.justify,
        style: const TextStyle(fontSize: 14.5, height: 1.5, fontFamily: 'Poppins',),
      ),
    );
  }

  static Widget _recoveryItem(String label, double percent) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$label — ${(percent * 100).toInt()}%",
            style: const TextStyle(fontWeight: FontWeight.bold, fontFamily: 'Poppins',),
          ),
          const SizedBox(height: 4),
          LinearProgressIndicator(
            value: percent,
            color: Colors.redAccent,
            backgroundColor: Colors.grey[300],
            minHeight: 8,
          ),
        ],
      ),
    );
  }

  static Widget _buildBarChart() {
    return BarChart(
      BarChartData(
        alignment: BarChartAlignment.spaceAround,
        barGroups: [
          _barGroup(2018, 35),
          _barGroup(2019, 45),
          _barGroup(2020, 55),
          _barGroup(2021, 70),
          _barGroup(2022, 85),
        ],
        titlesData: FlTitlesData(
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              getTitlesWidget: (value, _) => Text(
                value.toInt().toString(),
                style: const TextStyle(fontSize: 12),
              ),
            ),
          ),
          leftTitles: AxisTitles(
            sideTitles: SideTitles(showTitles: true, interval: 20),
          ),
        ),
        gridData: FlGridData(show: true),
        borderData: FlBorderData(show: false),
      ),
    );
  }

  static BarChartGroupData _barGroup(int year, double value) {
    return BarChartGroupData(
      x: year,
      barRods: [
        BarChartRodData(
          toY: value,
          color: Colors.redAccent,
          width: 18,
          borderRadius: BorderRadius.circular(4),
        ),
      ],
    );
  }
}
