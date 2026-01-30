import 'package:flutter/material.dart';
import 'package:golingo_project_d8/pdppage2.dart';


class PdpPage1 extends StatefulWidget {
  const PdpPage1({super.key});

  @override
  State<PdpPage1> createState() => _PdpPage1State();
}

class _PdpPage1State extends State<PdpPage1> {
  double opacity = 0;

  @override
  void initState() {
    super.initState();

    // Плавное появление
    Future.delayed(const Duration(milliseconds: 200), () {
      setState(() {
        opacity = 1;
      });
    });

    // Переход на следующую страницу
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (context) => const PdpPage2(),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: AnimatedOpacity(
            opacity: opacity,
            duration: const Duration(seconds: 1),
            child: Image.asset(
              "assets/pdp.png",
              width: 180,
            ),
          ),
        ),
      ),
    );
  }
}
