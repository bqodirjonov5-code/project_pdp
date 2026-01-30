import 'package:flutter/material.dart';
import 'package:golingo_project_d8/pdppage10.dart';
import 'package:golingo_project_d8/pdppage8.dart';

import 'package:get/get.dart';


class PdpPage9 extends StatelessWidget {
  const PdpPage9({super.key});

  @override
  Widget build(BuildContext context) {
    final int correct = Get.arguments?['correct'] ?? 0;
    final int total = Get.arguments?['total'] ?? 5;
    int incorrect = total - correct;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          Container(
            height: 300, width: double.infinity,
            decoration: const BoxDecoration(
              color: Color(0xFF00B227),
              borderRadius: BorderRadius.only(bottomLeft: Radius.circular(30), bottomRight: Radius.circular(30)),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  height: 140, width: 140,
                  decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: Colors.white30, width: 10)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text("Result", style: TextStyle(color: Colors.white)),
                      Text("${(correct * 100 / total).toInt()}%", style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          _statCard(correct, incorrect),
          const Spacer(),
          _actionButton("Restart the test", () => Get.off(() => const PdpPage8())),
          const SizedBox(height: 15),
          _actionButton("Return to main menu", () => Get.offAll(PdpPage10())),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _statCard(int c, int i) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 30),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)]),
      child: Column(
        children: [
          _resRow(Colors.green, "$c correct answers"),
          const Divider(),
          _resRow(Colors.red, "$i incorrect answers"),
        ],
      ),
    );
  }

  Widget _resRow(Color clr, String txt) => Row(children: [CircleAvatar(radius: 5, backgroundColor: clr), const SizedBox(width: 10), Text(txt)]);

  Widget _actionButton(String title, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30),
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 55), side: const BorderSide(color: Color(0xFF00B227)), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15))),
        child: Text(title, style: const TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
      ),
    );
  }
}