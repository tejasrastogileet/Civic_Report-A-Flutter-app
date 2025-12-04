import 'package:flutter/material.dart';

void main() {
  runApp(MaterialApp(
    home: AchievementsPage(),
    debugShowCheckedModeBanner: false,
  ));
}

class AchievementsPage extends StatelessWidget {
  final List<Map<String, String>> achievements = [
    {"Title": "10 Reports Submitted", "Date": "01 Sep 2025"},
    {"Title": "First Verified Report", "Date": "03 Sep 2025"},
    {"Title": "AI Accuracy Contributor", "Date": "05 Sep 2025"},
    {"Title": "Top Reporter of Month", "Date": "07 Sep 2025"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Stylish gradient background
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade800, Colors.cyan.shade200],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              SizedBox(height: 20),

              // 1. Logo
              Center(
                child: CircleAvatar(
                  radius: 50,
                  backgroundImage: AssetImage('assets/logos.jpg'),
                  backgroundColor: Colors.transparent,
                ),
              ),
              SizedBox(height: 10),

              // 2. App Name
              Text(
                'Civic Synergy',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 20),

              // 3. Page Title
              Text(
                'My Achievements',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: Colors.white70,
                ),
              ),
              SizedBox(height: 20),

              // 4. Achievements Table
              Expanded(
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: 16),
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: ListView(
                    children: achievements
                        .map((achieve) => Card(
                      elevation: 3,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      child: ListTile(
                        leading: Icon(Icons.emoji_events,
                            color: Colors.orange),
                        title: Text(
                          achieve["Title"]!,
                          style: TextStyle(
                              fontWeight: FontWeight.bold),
                        ),
                        trailing: Text(
                          achieve["Date"]!,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ),
                    ))
                        .toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
