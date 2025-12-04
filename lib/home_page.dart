import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool isHindi = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Civic Synergy"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: () {
              setState(() {
                isHindi = !isHindi;
              });
            },
            tooltip: isHindi ? "Switch to English" : "हिंदी में बदलें",
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.deepPurple),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CircleAvatar(
                    radius: 30,
                    backgroundColor: Colors.white,
                    child: Icon(Icons.account_circle, size: 50, color: Colors.deepPurple),
                  ),
                  SizedBox(height: 10),
                  Text("Welcome User", style: TextStyle(color: Colors.white, fontSize: 18)),
                ],
              ),
            ),
            _buildDrawerItem(context, Icons.home, "Home", '/home'),
            _buildDrawerItem(context, Icons.login, "Login", '/login'),
            _buildDrawerItem(context, Icons.report, "Report Complaint", '/report'),
            _buildDrawerItem(context, Icons.map, "Map", '/map'),
            _buildDrawerItem(context, Icons.list, "My Reports", '/myReports'),
            _buildDrawerItem(context, Icons.leaderboard, "Leaderboard", '/leaderboard'),
            _buildDrawerItem(context, Icons.emoji_events, "Achievements", '/achievements'),
            _buildDrawerItem(context, Icons.feedback, "Feedback", '/feedback'),
          ],
        ),
      ),
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/bg2.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          color: Colors.black.withOpacity(0.4),
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Column(
                    children: [
                      Image.asset("assets/logos.jpg", height: 100),
                      const SizedBox(height: 10),
                      Text(
                        "Civic Synergy",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.amber[300],
                          shadows: const [Shadow(blurRadius: 4, color: Colors.black87, offset: Offset(2,2))],
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        isHindi ? "“स्मार्ट नागरिक, स्मार्ट शहर”" : "“Smart Citizens, Smarter Cities”",
                        style: const TextStyle(
                          fontSize: 18,
                          fontStyle: FontStyle.italic,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Text(
                  isHindi ? "Civic Synergy के बारे में" : "About Civic Synergy",
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 10),
                Text(
                  isHindi
                      ? "Civic Synergy एक नागरिक-शक्ति प्लेटफ़ॉर्म है जो नागरिकों को गड़बड़ी रिपोर्ट करने में मदद करता है जैसे गड्ढे, कचरा, पानी की लीक और स्ट्रीटलाइट दोष। यह सीधे नगरपालिका अधिकारियों से नागरिकों को जोड़ता है, पारदर्शिता, जवाबदेही और तेज़ समाधान सुनिश्चित करता है।\n\nहमारा ऐप AI से शिकायत श्रेणी सुझाता है, GPS स्थान दर्ज करता है और रिपोर्ट को सीधे सही प्राधिकारी तक पहुँचाता है। यह नागरिक सहभागिता को बढ़ावा देने के लिए पुरस्कार और लीडरबोर्ड भी प्रदान करता है।"
                      : "Civic Synergy is a citizen-powered platform to report civic issues such as potholes, garbage, water leakage, and streetlight faults. It connects citizens directly with municipal authorities, ensuring transparency, accountability, and faster resolutions.\n\nOur app uses AI to auto-suggest complaint categories, records GPS location, and routes reports to the correct authority. It also encourages citizen engagement via rewards and leaderboard.",
                  style: const TextStyle(fontSize: 16, color: Colors.white70, height: 1.5),
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 30),
                Text(
                  isHindi ? "ऐप का उपयोग कैसे करें:" : "How to Use This App:",
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.white),
                ),
                const SizedBox(height: 15),
                _buildStepIconCard(Icons.camera_alt, isHindi ? "1. समस्या की तस्वीर लें या अपलोड करें।" : "1. Capture or upload an image of the issue."),
                _buildStepIconCard(Icons.gps_fixed, isHindi ? "2. GPS स्थान स्वतः पता लगाया जाता है।" : "2. GPS location is auto-detected."),
                _buildStepIconCard(Icons.analytics, isHindi ? "3. AI स्वतः शिकायत श्रेणी सुझाता है।" : "3. AI auto-suggests the complaint category."),
                _buildStepIconCard(Icons.send, isHindi ? "4. शिकायत जमा करें → सही प्राधिकारी को भेजा जाता है।" : "4. Submit complaint → auto-routed to authority."),
                _buildStepIconCard(Icons.track_changes, isHindi ? "5. स्थिति ट्रैक करें, पुरस्कार कमाएँ, और योगदान दें।" : "5. Track status, earn rewards, and contribute."),
                const SizedBox(height: 40),
                Center(
                  child: Column(
                    children: [
                      Text(
                        isHindi ? "भारत सरकार की पहल" : "A Government of India Initiative",
                        style: const TextStyle(fontSize: 14, color: Colors.grey, fontWeight: FontWeight.w500),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        isHindi ? "स्वच्छता अभियान के लिए स्मार्ट नागरिक" : "Smart Citizens for Swachhata Mission",
                        style: const TextStyle(fontSize: 14, color: Colors.amberAccent, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Align(
                        alignment: Alignment.bottomRight,
                        child: Text(
                          "Made by Team Pixel_Pioneers",
                          style: const TextStyle(fontSize: 12, color: Colors.white70),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  ListTile _buildDrawerItem(BuildContext context, IconData icon, String title, String routeName) {
    return ListTile(
      leading: Icon(icon, color: Colors.deepPurple),
      title: Text(title),
      onTap: () {
        Navigator.pushNamed(context, routeName);
      },
    );
  }

  Widget _buildStepIconCard(IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      elevation: 6,
      color: Colors.deepPurple.withOpacity(0.7),
      child: Padding(
        padding: const EdgeInsets.all(15),
        child: Row(
          children: [
            Icon(icon, color: Colors.amber, size: 30),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.w500),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
