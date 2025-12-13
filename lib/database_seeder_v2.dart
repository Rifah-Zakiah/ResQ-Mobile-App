import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DatabaseSeederV2 extends StatefulWidget {
  @override
  _DatabaseSeederV2State createState() => _DatabaseSeederV2State();
}

class _DatabaseSeederV2State extends State<DatabaseSeederV2> {
  final FirebaseFirestore _db = FirebaseFirestore.instance;
  String _status = "Ready to seed.";
  bool _isLoading = false;

  // --- DATA SETS (10 Dhaka + 5 Outside Dhaka) ---

  final List<Map<String, dynamic>> shelters = [
    // Dhaka
    {'name': 'Dhaka University Gymnasium', 'location': GeoPoint(23.7311, 90.3963), 'status': 'Open', 'capacity': 1000, 'contact': '01711000001'},
    {'name': 'Azimpur Community Center', 'location': GeoPoint(23.7289, 90.3836), 'status': 'Open', 'capacity': 500, 'contact': '01711000002'},
    {'name': 'Mirpur Indoor Stadium', 'location': GeoPoint(23.8071, 90.3636), 'status': 'Open', 'capacity': 2000, 'contact': '01711000003'},
    {'name': 'Tejgaon College Shelter', 'location': GeoPoint(23.7566, 90.3894), 'status': 'Full', 'capacity': 800, 'contact': '01711000004'},
    {'name': 'Uttara High School', 'location': GeoPoint(23.8702, 90.3986), 'status': 'Open', 'capacity': 600, 'contact': '01711000005'},
    {'name': 'Motijheel Govt. Boys High School', 'location': GeoPoint(23.7330, 90.4172), 'status': 'Open', 'capacity': 450, 'contact': '01711000006'},
    {'name': 'Lalmatia Mohila College', 'location': GeoPoint(23.7561, 90.3737), 'status': 'Closed', 'capacity': 400, 'contact': '01711000007'},
    {'name': 'Bashundhara Convention Center', 'location': GeoPoint(23.8191, 90.4526), 'status': 'Open', 'capacity': 3000, 'contact': '01711000008'},
    {'name': 'Gulshan Youth Club', 'location': GeoPoint(23.7949, 90.4143), 'status': 'Open', 'capacity': 300, 'contact': '01711000009'},
    {'name': 'Rampura Community Center', 'location': GeoPoint(23.7612, 90.4208), 'status': 'Open', 'capacity': 500, 'contact': '01711000010'},
    // Outside Dhaka
    {'name': 'MA Aziz Stadium Shelter', 'location': GeoPoint(22.3350, 91.8250), 'status': 'Open', 'capacity': 1500, 'contact': '01811000011'}, // Chittagong
    {'name': 'Sylhet Pilot School', 'location': GeoPoint(24.8949, 91.8687), 'status': 'Open', 'capacity': 600, 'contact': '01711000012'}, // Sylhet
    {'name': 'Khulna Zilla School', 'location': GeoPoint(22.8150, 89.5600), 'status': 'Open', 'capacity': 800, 'contact': '01911000013'}, // Khulna
    {'name': 'Rajshahi College Auditorium', 'location': GeoPoint(24.3636, 88.6241), 'status': 'Open', 'capacity': 700, 'contact': '01711000014'}, // Rajshahi
    {'name': 'Cox\'s Bazar Cyclone Shelter', 'location': GeoPoint(21.4272, 92.0058), 'status': 'Open', 'capacity': 2000, 'contact': '01811000015'}, // Cox's Bazar
  ];

  final List<Map<String, dynamic>> relief = [
    // Dhaka
    {'type': 'Dry Food', 'quantity': '5000 Packs', 'location': GeoPoint(23.7104, 90.4074), 'distributor': 'Red Crescent'},
    {'type': 'Clean Water', 'quantity': '10000 Liters', 'location': GeoPoint(23.7340, 90.3928), 'distributor': 'WASA Mobile Unit'},
    {'type': 'Blankets', 'quantity': '2000 Pcs', 'location': GeoPoint(23.7937, 90.4066), 'distributor': 'Brac Relief'},
    {'type': 'Medicine Kits', 'quantity': '500 Boxes', 'location': GeoPoint(23.7516, 90.3777), 'distributor': 'Gonoshasthaya Kendra'},
    {'type': 'Baby Food', 'quantity': '1000 Cans', 'location': GeoPoint(23.8680, 90.4020), 'distributor': 'Unicef Local'},
    {'type': 'Hygiene Kits', 'quantity': '3000 Packs', 'location': GeoPoint(23.7465, 90.4023), 'distributor': 'Care Bangladesh'},
    {'type': 'Tents', 'quantity': '200 Units', 'location': GeoPoint(23.7650, 90.4264), 'distributor': 'Army Relief'},
    {'type': 'Cooked Food', 'quantity': '5000 Meals', 'location': GeoPoint(23.7220, 90.4130), 'distributor': 'Bidyanondo'},
    {'type': 'Solar Lamps', 'quantity': '500 Units', 'location': GeoPoint(23.8103, 90.4125), 'distributor': 'Local NGO'},
    {'type': 'Clothing', 'quantity': '1000 Sets', 'location': GeoPoint(23.7805, 90.3493), 'distributor': 'Anjuman Mufidul Islam'},
    // Outside Dhaka
    {'type': 'Emergency Rice Supply', 'quantity': '2000 Sacks', 'location': GeoPoint(22.3569, 91.7832), 'distributor': 'Chittagong City Corp'}, // Chittagong
    {'type': 'Flood Relief Packs', 'quantity': '3000 Units', 'location': GeoPoint(24.8990, 91.8700), 'distributor': 'Sylhet Volunteers'}, // Sylhet
    {'type': 'Water Purification Tablets', 'quantity': '10000 Strips', 'location': GeoPoint(22.8456, 89.5403), 'distributor': 'Khulna Aid'}, // Khulna
    {'type': 'Winter Clothes', 'quantity': '1500 Pcs', 'location': GeoPoint(25.7439, 89.2752), 'distributor': 'Rangpur Foundation'}, // Rangpur
    {'type': 'Medical Supplies', 'quantity': '800 Boxes', 'location': GeoPoint(21.4272, 92.0058), 'distributor': 'Cox\'s Bazar Aid'}, // Cox's Bazar
  ];

  final List<Map<String, dynamic>> police = [
    // Dhaka
    {'name': 'Gulshan Police Station', 'contact': '01713373166', 'location': GeoPoint(23.7925, 90.4078), 'hours': '24/7'},
    {'name': 'Dhanmondi Police Station', 'contact': '01713373158', 'location': GeoPoint(23.7461, 90.3742), 'hours': '24/7'},
    {'name': 'Ramna Model Police Station', 'contact': '01713373125', 'location': GeoPoint(23.7413, 90.4094), 'hours': '24/7'},
    {'name': 'Tejgaon Police Station', 'contact': '01713373160', 'location': GeoPoint(23.7598, 90.3909), 'hours': '24/7'},
    {'name': 'Mirpur Model Police Station', 'contact': '01713373171', 'location': GeoPoint(23.8042, 90.3667), 'hours': '24/7'},
    {'name': 'Uttara West Police Station', 'contact': '01713373184', 'location': GeoPoint(23.8759, 90.3928), 'hours': '24/7'},
    {'name': 'Motijheel Police Station', 'contact': '01713373143', 'location': GeoPoint(23.7334, 90.4175), 'hours': '24/7'},
    {'name': 'Lalbagh Police Station', 'contact': '01713373134', 'location': GeoPoint(23.7215, 90.3840), 'hours': '24/7'},
    {'name': 'Shahbagh Police Station', 'contact': '01713373127', 'location': GeoPoint(23.7298, 90.3984), 'hours': '24/7'},
    {'name': 'Banani Police Station', 'contact': '01713373168', 'location': GeoPoint(23.7936, 90.4047), 'hours': '24/7'},
    // Outside Dhaka
    {'name': 'Kotwali Police Station', 'contact': '01713373255', 'location': GeoPoint(22.3384, 91.8372), 'hours': '24/7'}, // Chittagong
    {'name': 'Sylhet Kotwali Police Station', 'contact': '01713374517', 'location': GeoPoint(24.8950, 91.8690), 'hours': '24/7'}, // Sylhet
    {'name': 'Khulna Sadar Police Station', 'contact': '01713373290', 'location': GeoPoint(22.8160, 89.5550), 'hours': '24/7'}, // Khulna
    {'name': 'Boalia Model Police Station', 'contact': '01713373355', 'location': GeoPoint(24.3680, 88.6050), 'hours': '24/7'}, // Rajshahi
    {'name': 'Cox\'s Bazar Sadar Model Police Station', 'contact': '01713373666', 'location': GeoPoint(21.4390, 91.9750), 'hours': '24/7'}, // Cox's Bazar
  ];

  final List<Map<String, dynamic>> fire = [
    // Dhaka
    {'name': 'Fire Service HQ, Fulbaria', 'contact': '01730336699', 'location': GeoPoint(23.7240, 90.4080), 'hours': '24/7'},
    {'name': 'Tejgaon Fire Station', 'contact': '02-9112233', 'location': GeoPoint(23.7615, 90.3975), 'hours': '24/7'},
    {'name': 'Kurmitola Fire Station', 'contact': '02-8713344', 'location': GeoPoint(23.8195, 90.4120), 'hours': '24/7'},
    {'name': 'Mohammadpur Fire Station', 'contact': '02-9114455', 'location': GeoPoint(23.7650, 90.3630), 'hours': '24/7'},
    {'name': 'Mirpur Fire Station', 'contact': '02-9001122', 'location': GeoPoint(23.8055, 90.3685), 'hours': '24/7'},
    {'name': 'Lalbagh Fire Station', 'contact': '02-8617788', 'location': GeoPoint(23.7185, 90.3870), 'hours': '24/7'},
    {'name': 'Baridhara Fire Station', 'contact': '02-9882233', 'location': GeoPoint(23.8020, 90.4215), 'hours': '24/7'},
    {'name': 'Uttara Fire Station', 'contact': '02-8915566', 'location': GeoPoint(23.8730, 90.3950), 'hours': '24/7'},
    {'name': 'Khilgaon Fire Station', 'contact': '02-7218899', 'location': GeoPoint(23.7520, 90.4230), 'hours': '24/7'},
    {'name': 'Demra Fire Station', 'contact': '02-7500112', 'location': GeoPoint(23.7080, 90.4510), 'hours': '24/7'},
    // Outside Dhaka
    {'name': 'Agrabad Fire Station', 'contact': '031-716326', 'location': GeoPoint(22.3250, 91.8150), 'hours': '24/7'}, // Chittagong
    {'name': 'Sylhet Fire Service', 'contact': '0821-712020', 'location': GeoPoint(24.8920, 91.8720), 'hours': '24/7'}, // Sylhet
    {'name': 'Boyra Fire Station', 'contact': '041-761761', 'location': GeoPoint(22.8400, 89.5350), 'hours': '24/7'}, // Khulna
    {'name': 'Rajshahi Sadar Fire Station', 'contact': '0721-774224', 'location': GeoPoint(24.3740, 88.6010), 'hours': '24/7'}, // Rajshahi
    {'name': 'Barisal River Fire Station', 'contact': '0431-64801', 'location': GeoPoint(22.7010, 90.3535), 'hours': '24/7'}, // Barisal
  ];

  final List<Map<String, dynamic>> medical = [
    // Dhaka
    {'name': 'Dhaka Medical College Hospital', 'contact': '02-55165088', 'location': GeoPoint(23.7250, 90.3970), 'hours': '24/7'},
    {'name': 'Square Hospital', 'contact': '10616', 'location': GeoPoint(23.7530, 90.3815), 'hours': '24/7'},
    {'name': 'United Hospital', 'contact': '10666', 'location': GeoPoint(23.8045, 90.4156), 'hours': '24/7'},
    {'name': 'Evercare Hospital', 'contact': '10678', 'location': GeoPoint(23.8105, 90.4310), 'hours': '24/7'},
    {'name': 'Ibn Sina Hospital', 'contact': '10615', 'location': GeoPoint(23.7440, 90.3730), 'hours': '24/7'},
    {'name': 'Birdem General Hospital', 'contact': '02-9661551', 'location': GeoPoint(23.7385, 90.3965), 'hours': '24/7'},
    {'name': 'Kurmitola General Hospital', 'contact': '02-55062350', 'location': GeoPoint(23.8190, 90.4090), 'hours': '24/7'},
    {'name': 'Sir Salimullah Medical College', 'contact': '02-7319002', 'location': GeoPoint(23.7100, 90.4005), 'hours': '24/7'},
    {'name': 'Popular Diagnostic Center', 'contact': '09613787801', 'location': GeoPoint(23.7390, 90.3830), 'hours': '08:00 - 22:00'},
    {'name': 'Holy Family Red Crescent', 'contact': '02-8311721', 'location': GeoPoint(23.7450, 90.4050), 'hours': '24/7'},
    // Outside Dhaka
    {'name': 'Chittagong Medical College Hospital', 'contact': '031-619400', 'location': GeoPoint(22.3589, 91.8217), 'hours': '24/7'}, // Chittagong
    {'name': 'MAG Osmani Medical College', 'contact': '0821-713667', 'location': GeoPoint(24.9036, 91.8627), 'hours': '24/7'}, // Sylhet
    {'name': 'Khulna Medical College Hospital', 'contact': '041-760350', 'location': GeoPoint(22.8280, 89.5420), 'hours': '24/7'}, // Khulna
    {'name': 'Rajshahi Medical College Hospital', 'contact': '0721-776001', 'location': GeoPoint(24.3710, 88.5950), 'hours': '24/7'}, // Rajshahi
    {'name': 'Cox\'s Bazar Sadar Hospital', 'contact': '0341-63773', 'location': GeoPoint(21.4420, 91.9720), 'hours': '24/7'}, // Cox's Bazar
  ];

  final List<Map<String, dynamic>> ngo = [
    // Dhaka
    {'name': 'BRAC Head Office', 'contact': '02-222281265', 'location': GeoPoint(23.7806, 90.4038), 'hours': '09:00 - 17:00'},
    {'name': 'Red Crescent Society', 'contact': '02-9330188', 'location': GeoPoint(23.7455, 90.4055), 'hours': '24/7'},
    {'name': 'Oxfam in Bangladesh', 'contact': '02-9886885', 'location': GeoPoint(23.7950, 90.4040), 'hours': '09:00 - 17:00'},
    {'name': 'ActionAid Bangladesh', 'contact': '02-55035555', 'location': GeoPoint(23.7930, 90.4010), 'hours': '09:00 - 17:00'},
    {'name': 'Care Bangladesh', 'contact': '02-55035000', 'location': GeoPoint(23.7465, 90.4023), 'hours': '09:00 - 17:00'},
    {'name': 'Save the Children', 'contact': '02-9861690', 'location': GeoPoint(23.7960, 90.4050), 'hours': '09:00 - 17:00'},
    {'name': 'Jaago Foundation', 'contact': '01777742160', 'location': GeoPoint(23.7935, 90.4045), 'hours': '10:00 - 18:00'},
    {'name': 'Bidyanondo Foundation', 'contact': '01878116232', 'location': GeoPoint(23.8015, 90.3650), 'hours': '09:00 - 18:00'},
    {'name': 'Manusher Jonno Foundation', 'contact': '02-222282547', 'location': GeoPoint(23.7945, 90.4035), 'hours': '09:00 - 17:00'},
    {'name': 'ASA Bangladesh', 'contact': '02-9116375', 'location': GeoPoint(23.7610, 90.3680), 'hours': '09:00 - 17:00'},
    // Outside Dhaka
    {'name': 'YPSA Chittagong', 'contact': '031-671479', 'location': GeoPoint(22.3650, 91.8050), 'hours': '09:00 - 17:00'}, // Chittagong
    {'name': 'FIVDB Sylhet', 'contact': '0821-716634', 'location': GeoPoint(24.8900, 91.8800), 'hours': '09:00 - 17:00'}, // Sylhet
    {'name': 'Jagrata Juba Shangha', 'contact': '041-720112', 'location': GeoPoint(22.8300, 89.5500), 'hours': '09:00 - 17:00'}, // Khulna
    {'name': 'CCDB Rajshahi', 'contact': '0721-775533', 'location': GeoPoint(24.3650, 88.6100), 'hours': '09:00 - 17:00'}, // Rajshahi
    {'name': 'Coast Foundation', 'contact': '0341-64890', 'location': GeoPoint(21.4350, 91.9800), 'hours': '09:00 - 17:00'}, // Cox's Bazar
  ];

  final List<Map<String, dynamic>> evacuation = [
    // Dhaka
    {'name': 'Dhaka City Ambulance Service', 'contact': '01713000000', 'location': GeoPoint(23.7500, 90.3900), 'hours': '24/7'},
    {'name': 'Al-Markazul Islami Ambulance', 'contact': '01711666555', 'location': GeoPoint(23.7620, 90.3650), 'hours': '24/7'},
    {'name': 'Anjuman Mufidul Islam Ambulance', 'contact': '02-9336611', 'location': GeoPoint(23.7350, 90.4150), 'hours': '24/7'},
    {'name': 'Fire Service Ambulance', 'contact': '02-9555555', 'location': GeoPoint(23.7240, 90.4080), 'hours': '24/7'},
    {'name': 'Rapid Action Battalion Rescue', 'contact': '101', 'location': GeoPoint(23.8650, 90.4000), 'hours': '24/7'},
    {'name': 'Tourist Police Rescue Team', 'contact': '01320222222', 'location': GeoPoint(23.7900, 90.4100), 'hours': '24/7'},
    {'name': 'Coast Guard Rescue (River)', 'contact': '01769444999', 'location': GeoPoint(23.7000, 90.4200), 'hours': '24/7'},
    {'name': 'Air Ambulance (Square)', 'contact': '01713186866', 'location': GeoPoint(23.7530, 90.3815), 'hours': '24/7'},
    {'name': 'Impulse Emergency Transport', 'contact': '10644', 'location': GeoPoint(23.7700, 90.4050), 'hours': '24/7'},
    {'name': 'Universal Medical Transport', 'contact': '10667', 'location': GeoPoint(23.7550, 90.3950), 'hours': '24/7'},
    // Outside Dhaka
    {'name': 'Chittagong Ambulance Service', 'contact': '01819000000', 'location': GeoPoint(22.3450, 91.8300), 'hours': '24/7'}, // Chittagong
    {'name': 'Sylhet Emergency Transport', 'contact': '01711000020', 'location': GeoPoint(24.9000, 91.8750), 'hours': '24/7'}, // Sylhet
    {'name': 'Khulna City Ambulance', 'contact': '01911000030', 'location': GeoPoint(22.8200, 89.5550), 'hours': '24/7'}, // Khulna
    {'name': 'Rajshahi Support Unit', 'contact': '01711000040', 'location': GeoPoint(24.3700, 88.6000), 'hours': '24/7'}, // Rajshahi
    {'name': 'Cox\'s Bazar Tourist Rescue', 'contact': '01811000050', 'location': GeoPoint(21.4200, 91.9700), 'hours': '24/7'}, // Cox's Bazar
  ];

  Future<void> _seedAll() async {
    setState(() { _isLoading = true; _status = "Seeding... Please wait."; });

    try {
      await _batchWrite('shelters', shelters);
      await _batchWrite('relief', relief);
      await _batchWrite('police', police);
      await _batchWrite('fire_service', fire);
      await _batchWrite('medical', medical);
      await _batchWrite('ngo', ngo);
      await _batchWrite('evacuation', evacuation);

      setState(() { _isLoading = false; _status = "✅ All Collections Seeded Successfully!"; });
    } catch (e) {
      setState(() { _isLoading = false; _status = "❌ Error: $e"; });
    }
  }

  Future<void> _batchWrite(String col, List<Map<String, dynamic>> data) async {
    WriteBatch batch = _db.batch();
    for (var doc in data) {
      DocumentReference ref = _db.collection(col).doc(); // Auto-ID
      batch.set(ref, doc);
    }
    await batch.commit();
    print("Seeded $col");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin: Database Seeder")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(_status, textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 30),
            _isLoading
                ? CircularProgressIndicator()
                : ElevatedButton.icon(
              onPressed: _seedAll,
              icon: Icon(Icons.cloud_upload),
              label: Text("SEED DATABASE (ONE CLICK)"),
              style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)
              ),
            ),
            SizedBox(height: 20),
            Text("Warning: This will add 105+ documents to your Firestore.", style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}