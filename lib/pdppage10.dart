import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:golingo_project_d8/pdp_page12.dart';
import 'package:golingo_project_d8/pdppage11.dart';
import 'package:google_fonts/google_fonts.dart';



class PdpPage10 extends StatefulWidget {
  const PdpPage10({super.key});

  @override
  State<PdpPage10> createState() => _PdpPage10State();
}

class _PdpPage10State extends State<PdpPage10> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          "My level",
          style: GoogleFonts.poppins(
            color: Colors.black,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: CircleAvatar(
              radius: 22,
              backgroundColor: const Color(0xFF00B227),
              child: CircleAvatar(
                radius: 20,
                backgroundImage: const AssetImage("assets/kalla.png"),
              ),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        children: [
          _buildLevelItem("Flutter", "9/2", Icons.flutter_dash, Colors.blue),
          _buildLevelItem("Python", "9/0", Icons.code, Colors.yellow[700]!),
          _buildLevelItem("Java", "9/1", Icons.coffee, Colors.red),
          _buildLevelItem("Frontend", "9/3", Icons.html, Colors.orange),
          _buildLevelItem("C#", "9/0", Icons.gamepad, Colors.purple),
          _buildLevelItem("C++", "9/0", Icons.settings, Colors.blueAccent),
          _buildLevelItem("Android", "9/2", Icons.android, Colors.green),
          _buildLevelItem("iOS", "9/0", Icons.apple, Colors.black),
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        onTap: (index) {
          if (index == 0) {
            // Home ga qaytish (kerak bo'lsa)
          } else if (index == 1) {
            Get.to(() => const PdpPage11());
          } else if (index == 2) {
            Get.to(() => const PdpPage12()); // Profile sahifasiga o'tish
          }
        },
        showSelectedLabels: false,
        showUnselectedLabels: false,
        selectedItemColor: Colors.green,
        unselectedItemColor: Colors.black54,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined, size: 30),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart, size: 30),
            label: "",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline, size: 30),
            label: "",
          ),
        ],
      ),
    );
  }

  Widget _buildLevelItem(String title, String score, IconData icon, Color iconColor) {
    return InkWell( // GestureDetector o'rniga InkWell ishlatish chiroyliroq (click effekti bor)
      onTap: () => Get.to(() => const PdpPage11()),
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F5F5),
          borderRadius: BorderRadius.circular(15),
        ),
        child: Row(
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor),
            ),
            const SizedBox(width: 15),
            Expanded(
              child: Text(
                title,
                style: GoogleFonts.poppins(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ),
            RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: score.split('/')[0],
                    style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  TextSpan(
                    text: " / ${score.split('/')[1]}",
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.black54),
          ],
        ),
      ),
    );
  }
}