import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:golingo_project_d8/pdppage5.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class PdpPage4 extends StatefulWidget {
  const PdpPage4({super.key});

  @override
  State<PdpPage4> createState() => _PdpPage4State();
}

class _PdpPage4State extends State<PdpPage4> {
  final TextEditingController pinController = TextEditingController();
  Timer? _timer;
  int _start = 59;

  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        timer.cancel();
      } else {
        if (mounted) {
          setState(() {
            _start--;
          });
        }
      }
    });
  }

  @override
  void initState() {
    super.initState();
    startTimer();
  }

  @override
  void dispose() {
    pinController.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _navigateToNextPage() {
    _timer?.cancel();
    Future.microtask(() {
      if (mounted) {
        Get.offAll(() => const PdpPage5());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              const SizedBox(height: 40),
              Image.asset("assets/pdp.png", height: 80),
              const SizedBox(height: 50),
              PinCodeTextField(
                appContext: context,
                length: 4,
                controller: pinController,
                keyboardType: TextInputType.number,
                animationType: AnimationType.fade,
                pinTheme: PinTheme(
                  shape: PinCodeFieldShape.box,
                  borderRadius: BorderRadius.circular(16),
                  fieldHeight: 70,
                  fieldWidth: 65,
                  activeColor: const Color(0xff00B533),
                  inactiveColor: Colors.grey.shade300,
                  selectedColor: const Color(0xff00B533),
                  borderWidth: 1,
                ),
                onCompleted: (value) {
                  _navigateToNextPage();
                },
              ),
              const SizedBox(height: 40),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  children: [
                    const TextSpan(text: "Send again after "),
                    TextSpan(
                      text: "( $_start seconds )",
                      style: const TextStyle(
                        color: Color(0xff00B533),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              if (_start == 0)
                GestureDetector(
                  onTap: () {
                    setState(() {
                      _start = 59;
                    });
                    startTimer();
                  },
                  child: Text(
                    "Resend OTP",
                    style: GoogleFonts.poppins(
                      color: const Color(0xff00B533),
                      fontWeight: FontWeight.bold,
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