import 'package:flutter/material.dart';

class MyReportsPage extends StatefulWidget {
  const MyReportsPage({super.key});

  @override
  State<MyReportsPage> createState() => _MyReportsPageState();
}

class _MyReportsPageState extends State<MyReportsPage>
    with SingleTickerProviderStateMixin {
  final List<Map<String, String>> complaints = [
    {
      "date": "2025-09-01",
      "problem": "Garbage not collected",
      "ministry": "Sanitation",
      "place": "Sector 62, Noida",
      "status": "Pending",
    },
    {
      "date": "2025-09-03",
      "problem": "Pothole on main road",
      "ministry": "Public Works",
      "place": "MG Road, Ghaziabad",
      "status": "Solved",
    },
    {
      "date": "2025-09-05",
      "problem": "Streetlight not working",
      "ministry": "Electricity",
      "place": "Sector 18, Noida",
      "status": "Pending",
    },
    {
      "date": "2025-09-06",
      "problem": "Water leakage",
      "ministry": "Water Board",
      "place": "Laxmi Nagar, Delhi",
      "status": "Solved",
    },
    {
      "date": "2025-09-08",
      "problem": "Overflowing dustbin",
      "ministry": "Sanitation",
      "place": "Connaught Place, Delhi",
      "status": "Pending",
    },
  ];

  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller =
        AnimationController(vsync: this, duration: const Duration(seconds: 2));
    _fadeAnimation = CurvedAnimation(parent: _controller, curve: Curves.easeIn);
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildTableRow(Map<String, String> complaint, int index) {
    return AnimatedBuilder(
      animation: _fadeAnimation,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(50 * (1 - _fadeAnimation.value), 0),
            child: child,
          ),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: complaint["status"] == "Solved"
              ? Colors.green.shade100
              : Colors.red.shade100,
          border: Border(
            bottom: BorderSide(color: Colors.grey.shade400, width: 0.5),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: [
            Expanded(flex: 2, child: Text(complaint["date"]!)),
            Expanded(flex: 3, child: Text(complaint["problem"]!)),
            Expanded(flex: 3, child: Text(complaint["ministry"]!)),
            Expanded(flex: 3, child: Text(complaint["place"]!)),
            Expanded(
              flex: 2,
              child: Text(
                complaint["status"]!,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: complaint["status"] == "Solved"
                      ? Colors.green
                      : Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Previous Complaints"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(seconds: 2),
              curve: Curves.easeInOut,
              child: Image.asset(
                'assets/logos.jpg',
                width: double.infinity,
                height: 180,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Column(
                children: [
                  Container(
                    color: Colors.teal,
                    padding: const EdgeInsets.all(8),
                    child: Row(
                      children: const [
                        Expanded(flex: 2, child: Text('Date', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 3, child: Text('Problem', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 3, child: Text('Ministry', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 3, child: Text('Place', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                        Expanded(flex: 2, child: Text('Status', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  ...complaints.asMap().entries.map(
                        (entry) => buildTableRow(entry.value, entry.key),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "User: Tejas\nEmail: tejas.2428cse990@kiet.edu",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
