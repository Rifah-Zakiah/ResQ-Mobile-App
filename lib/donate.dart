import 'package:flutter/material.dart';

class DonatePage extends StatefulWidget {
  const DonatePage({Key? key}) : super(key: key);

  @override
  State<DonatePage> createState() => _DonatePageState();
}

class _DonatePageState extends State<DonatePage> {
  double? selectedOneTimeAmount;
  double? selectedMonthlyAmount;
  String? paymentMethod;

  final TextEditingController _customAmountController = TextEditingController();
  final TextEditingController _customMonthlyController = TextEditingController();

  final List<double> oneTimeAmounts = [500, 1000, 2000, 5000, 10000];
  final List<double> monthlyAmounts = [200, 500, 1000, 2000, 5000];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Support Our Mission",
          style: TextStyle(fontFamily: 'PlayfairDisplay', color: Colors.brown, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 1,
        actions: [
          IconButton(onPressed: () {Navigator.pushNamed(context, '/profile');}, icon: const Icon(Icons.face)),
          IconButton(onPressed: () {Navigator.pushNamed(context, '/need_help');}, icon: const Icon(Icons.error_outline, color: Colors.red,)),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 10),
            const Text(
              "Help us provide immediate disaster relief",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay',),
            ),
            const SizedBox(height: 5),
            const Text(
              "Your donation helps us provide emergency response, supplies, and recovery support to communities affected by disasters.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54, fontFamily: 'Poppins',),
            ),
            const SizedBox(height: 20),

            // --- One-time Donation ---
            _buildDonationCard(
              title: "❤️ One-time Donation",
              amounts: oneTimeAmounts,
              selectedAmount: selectedOneTimeAmount,
              onAmountTap: (value) => setState(() => selectedOneTimeAmount = value),
              customController: _customAmountController,
              buttonText: "Donate Now",
              onButtonPressed: () {
                _showDialog("Thank you!", "Your one-time donation has been recorded!");
              },
            ),

            const SizedBox(height: 20),

            // --- Monthly Support ---
            _buildDonationCard(
              title: "🎁 Monthly Support",
              amounts: monthlyAmounts,
              selectedAmount: selectedMonthlyAmount,
              onAmountTap: (value) => setState(() => selectedMonthlyAmount = value),
              customController: _customMonthlyController,
              buttonText: "Start Monthly Support",
              onButtonPressed: () {
                _showDialog("Thank you!", "Your monthly support has been activated!");
              },
            ),

            const SizedBox(height: 20),

            // --- Impact Section ---
            _buildImpactSection(),
          ],
        ),
      ),
    );
  }

  Widget _buildDonationCard({
    required String title,
    required List<double> amounts,
    required double? selectedAmount,
    required Function(double) onAmountTap,
    required TextEditingController customController,
    required String buttonText,
    required VoidCallback onButtonPressed,
  }) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay',)),
            const SizedBox(height: 12),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: [
                ...amounts.map((amount) => _buildAmountButton(amount, selectedAmount, onAmountTap)),
                _buildAmountButton(null, selectedAmount, onAmountTap, isCustom: true),
              ],
            ),
            const SizedBox(height: 10),
            TextField(
              controller: customController,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: "Enter custom amount (৳)",
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 16),
            const Text("Choose Payment Method", style: TextStyle(fontWeight: FontWeight.w600, fontFamily: 'Poppins',)),
            const SizedBox(height: 10),
            Wrap(
              spacing: 12,
              runSpacing: 10,
              children: [
                _buildPaymentOption(Icons.credit_card, "Credit/Debit Card"),
                _buildPaymentOption(Icons.phone_android, "bKash"),
                _buildPaymentOption(Icons.account_balance_wallet, "Nagad"),
                _buildPaymentOption(Icons.account_balance, "Bank Transfer"),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: onButtonPressed,
              icon: const Icon(Icons.favorite, color: Colors.white),
              label: Text(buttonText),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.redAccent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmountButton(double? amount, double? selectedAmount, Function(double) onAmountTap, {bool isCustom = false}) {
    bool isSelected = !isCustom && amount == selectedAmount;
    return GestureDetector(
      onTap: () {
        if (!isCustom && amount != null) onAmountTap(amount);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.redAccent : Colors.white,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: isSelected ? Colors.redAccent : Colors.grey.shade300),
        ),
        child: Text(
          isCustom ? "Custom" : "৳${amount!.toStringAsFixed(0)}",
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildPaymentOption(IconData icon, String label) {
    return Container(
      width: 140,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, size: 30, color: Colors.redAccent),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildImpactSection() {
    return Card(
      color: Colors.grey.shade100,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: const [
            Text("Your Impact", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, fontFamily: 'PlayfairDisplay',)),
            SizedBox(height: 10),
            Text("৳500 - Provides food for a family of 4 for 3 days", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, fontFamily: 'Poppins',)),
            Text("৳1,000 - Provides clean water to 10 people for a week", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, fontFamily: 'Poppins',)),
            Text("৳5,000 - Provides shelter materials for a family", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, fontFamily: 'Poppins',)),
          ],
        ),
      ),
    );
  }

  void _showDialog(String title, String message) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("OK")),
        ],
      ),
    );
  }
}
