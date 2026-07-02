import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:ujaa/widget/colors.dart';

import '../../widget/btn.dart';
import 'add_number.dart';

class Begin extends StatefulWidget {
  const Begin({super.key});

  @override
  State<Begin> createState() => _BeginState();
}

class _BeginState extends State<Begin> {
  @override
  Widget build(BuildContext context) {
    final mediaQuery = MediaQuery.of(context);
    final screenHeight = mediaQuery.size.height;
    final screenWidth = mediaQuery.size.width;
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              decoration: const BoxDecoration(
                  color: Color.fromARGB(255, 185, 207, 205),
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(40),
                      bottomRight: Radius.circular(40))),
              height: screenHeight * 0.45,
              width: screenWidth,
              padding: const EdgeInsets.only(top: 40),
              child: Lottie.asset(
                'assets/animations/bus1.json',
                fit: BoxFit.contain,
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: screenHeight * 0.05),
                  Text(
                    "Bienvenue",
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w700,
                      fontSize: screenWidth * 0.05,
                    ),
                  ),
                  SizedBox(height: screenHeight * 0.02),
                  Text(
                    'Ujaa Mobility, le clic qui façonne vos voyages.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        color: primary,
                        fontSize: screenWidth * 0.04,
                        fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: screenHeight * 0.15),
                  btn('Commencer', () {
                    setState(() {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                            builder: (context) => const AddNumber(
                                initAction: 'INITIALIZATION')),
                      );
                    });
                  })
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
