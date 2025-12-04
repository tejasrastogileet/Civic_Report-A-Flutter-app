import 'package:flutter/material.dart';

class LeaderboardPage extends StatefulWidget {
  const LeaderboardPage({super.key});

  @override
  State<LeaderboardPage> createState() => _LeaderboardPageState();
}

class _LeaderboardPageState extends State<LeaderboardPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  // Strongly typed list ✅
  final List<Map<String, dynamic>> players = [
    {"name": "Rahul Verma", "score": 980},
    {"name": "Anjali Sharma", "score": 920},
    {"name": "Rohan Gupta", "score": 890},
    {"name": "Meena Singh", "score": 860},
    {"name": "Uncle Mishra", "score": 830},
    {"name": "Karan Yadav", "score": 800},
  ];

  @override
  void initState() {
    super.initState();
    _controller =
    AnimationController(vsync: this, duration: const Duration(seconds: 2))
      ..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[900],
      body: SafeArea(
        child: Column(
          children: [
            // Top Logo + Title
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Image.asset(
                    "assets/logos.jpg",
                    height: 80,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "Civic Synergy",
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 4),
                  const Text(
                    "Leaderboard",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                    ),
                  ),
                  SizedBox(height: 6),
                  const Text(
                    "📍 Muradnagar, Ghaziabad",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.amberAccent,
                    ),
                  ),
                ],
              ),
            ),

            // Top Player Highlight
            ScaleTransition(
              scale: Tween(begin: 1.0, end: 1.1).animate(
                CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
              ),
              child: Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                color: Colors.amber[600],
                margin:
                const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
                  child: Row(
                    children: [
                      const Icon(Icons.emoji_events,
                          color: Colors.white, size: 40),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              players[0]["name"],
                              style: const TextStyle(
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: List.generate(
                                5,
                                    (i) => const Icon(Icons.star,
                                    size: 14, color: Colors.white70),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        players[0]["score"].toString(),
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Other Players List
            Expanded(
              child: ListView.builder(
                itemCount: players.length - 1,
                itemBuilder: (context, index) {
                  final player = players[index + 1];
                  return AnimatedContainer(
                    duration: Duration(milliseconds: 500 + (index * 100)),
                    curve: Curves.easeInOut,
                    margin:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                    child: Card(
                      color: Colors.deepPurple[700],
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.deepPurple,
                          child: Text(
                            player["name"][0], // ✅ first letter
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                        title: Text(
                          player["name"],
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                          ),
                        ),
                        trailing: Text(
                          player["score"].toString(),
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
