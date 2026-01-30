import 'dart:async';
import 'package:flutter/material.dart';
import 'package:golingo_project_d8/pdppage9.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';


class PdpPage8 extends StatefulWidget {
  const PdpPage8({super.key});

  @override
  State<PdpPage8> createState() => _PdpPage8State();
}

class _PdpPage8State extends State<PdpPage8> {
  int currentQuestionIndex = 0;
  int correctAnswers = 0;
  int secondsLeft = 30;
  Timer? _timer;

  final List<Map<String, dynamic>> questions = [
    {
      "q": "Flutter qaysi dasturlash tiliga asoslangan?",
      "options": ["Java", "Dart", "Swift", "Kotlin"],
      "answer": 1 // Dart
    },
    {
      "q": "Widgetlar necha turga bo'linadi?",
      "options": ["2 turga", "3 turga", "4 turga", "Cheksiz"],
      "answer": 0 // 2 turga
    },
    {
      "q": "Holatni (state) yangilash uchun qaysi metod ishlatiladi?",
      "options": ["update()", "refresh()", "setState()", "build()"],
      "answer": 2 // setState
    },
    {
      "q": "Flutter-da 'main.dart' fayli nima vazifani bajaradi?",
      "options": ["Dizayn fayli", "Dasturning kirish nuqtasi", "Faqat importlar uchun", "Hech qanday"],
      "answer": 1 // Kirish nuqtasi
    },
    {
      "q": "Material Design qaysi kompaniyaga tegishli?",
      "options": ["Apple", "Microsoft", "Google", "Meta"],
      "answer": 2 // Google
    },
  ];

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    _timer?.cancel();
    secondsLeft = 30;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (secondsLeft > 0) {
          secondsLeft--;
        } else {
          checkAnswer(-1); // Vaqt tugasa xato deb o'tkazish
        }
      });
    });
  }

  void checkAnswer(int selectedIndex) {
    bool isCorrect = selectedIndex == questions[currentQuestionIndex]['answer'];
    if (isCorrect) correctAnswers++;

    Get.snackbar(
      isCorrect ? "To'g'ri!" : "Noto'g'ri!",
      isCorrect ? "Barakalla!" : "Keyingi safar omad!",
      backgroundColor: isCorrect ? Colors.green.withOpacity(0.8) : Colors.red.withOpacity(0.8),
      colorText: Colors.white,
      duration: const Duration(milliseconds: 1000),
    );

    Future.delayed(const Duration(milliseconds: 1100), () {
      if (currentQuestionIndex < questions.length - 1) {
        setState(() {
          currentQuestionIndex++;
          startTimer();
        });
      } else {
        _timer?.cancel();
        Get.off(() => const PdpPage9(), arguments: {
          "correct": correctAnswers,
          "total": questions.length,
        });
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    var q = questions[currentQuestionIndex];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: Text("Flutter Quiz", style: GoogleFonts.poppins(color: Colors.black, fontSize: 16)),
      ),
      body: Column(
        children: [
          const SizedBox(height: 30),
          Stack(
            alignment: Alignment.topCenter,
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.symmetric(horizontal: 20),
                padding: const EdgeInsets.fromLTRB(20, 50, 20, 30),
                decoration: BoxDecoration(color: const Color(0xFF00B227), borderRadius: BorderRadius.circular(25)),
                child: Column(
                  children: [
                    Text("${currentQuestionIndex + 1}/${questions.length}", style: const TextStyle(color: Colors.white70)),
                    const SizedBox(height: 10),
                    Text(
                      q['q'],
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w500),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: -30,
                child: Container(
                  height: 60, width: 60,
                  decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: const Color(0xFF00B227), width: 4)),
                  alignment: Alignment.center,
                  child: Text("$secondsLeft", style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Color(0xFF00B227))),
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          ...List.generate(q['options'].length, (index) {
            return _buildOption(q['options'][index], index);
          }),
        ],
      ),
    );
  }

  Widget _buildOption(String text, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      child: InkWell(
        onTap: () => checkAnswer(index),
        borderRadius: BorderRadius.circular(15),
        child: Container(
          width: double.infinity, padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(border: Border.all(color: const Color(0xFF00B227)), borderRadius: BorderRadius.circular(15)),
          child: Text(text, style: GoogleFonts.poppins(fontSize: 16)),
        ),
      ),
    );
  }
}