import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class PdpPage11 extends StatefulWidget {
  const PdpPage11({super.key});

  @override
  State<PdpPage11> createState() => _PdpPage11State();
}

class _PdpPage11State extends State<PdpPage11> {
  final List<Map<String, dynamic>> leaders = [
    {"name": "Alex Paul", "score": 2550, "rank": 1},
    {"name": "Richerd Maxims", "score": 2255, "rank": 2},
    {"name": "MsClara", "score": 1990, "rank": 3},
    {"name": "Thomy Bear", "score": 1985, "rank": 4},
    {"name": "Sandra White", "score": 1880, "rank": 5},
    {"name": "Richerd Maxims", "score": 1860, "rank": 6},
    {"name": "You", "score": 1700, "rank": 7},
    {"name": "Thomy Bear", "score": 1500, "rank": 8},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leadingWidth: 100,
        leading: TextButton.icon(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          label: const Text("Back", style: TextStyle(color: Colors.black, fontSize: 16)),
        ),
      ),
      body: Column(
        children: [
          Image.asset("assets/flutter.png", height: 100, width: 100, errorBuilder: (c, e, s) => const Icon(Icons.flutter_dash, size: 100, color: Colors.blue)),
          const SizedBox(height: 10),
          Text(
            "Flutter",
            style: GoogleFonts.poppins(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),
          _buildLeaderTile("You", 1200, 7, "https://i.pravatar.cc/150?u=me", isMe: true),
          const Divider(height: 1, thickness: 1),
          Expanded(
            child: ListView.builder(
              itemCount: leaders.length,
              itemBuilder: (context, index) {
                final user = leaders[index];
                return _buildLeaderTile(
                  user['name'],
                  user['score'],
                  user['rank'],
                  "https://i.pravatar.cc/150?u=${user['name']}${index}",
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLeaderTile(String name, int score, int rank, String imgUrl, {bool isMe = false}) {
    return Container(
      color: isMe ? const Color(0xFFF5F5F5) : Colors.transparent,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          SizedBox(
            width: 30,
            child: Text("$rank", style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
          ),
          CircleAvatar(
            radius: 25,
            backgroundColor: Colors.grey[200],
            backgroundImage: NetworkImage(imgUrl),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Text(
              name,
              style: GoogleFonts.poppins(
                fontSize: 16,
                fontWeight: isMe ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ),
          const Icon(Icons.star, color: Colors.amber, size: 20),
          const SizedBox(width: 5),
          Text(
            "$score",
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}