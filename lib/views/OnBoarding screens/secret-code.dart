import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import '../../widget/colors.dart';
import 'confirm.dart';

class secreCode extends StatefulWidget {
  final String phoneNumber;
  final String uniqueKey;
  final String initAction;
  const secreCode(
      {super.key,
      required this.phoneNumber,
      required this.uniqueKey,
      required this.initAction});

  @override
  State<secreCode> createState() => _secreCodeState();
}

class _secreCodeState extends State<secreCode> {
  final PasswordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final defaultPinPutTheme = PinTheme(
        width: 56,
        height: 60,
        textStyle: const TextStyle(
          fontSize: 22,
          color: primary,
        ),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: Colors.grey)));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3F3),
        leading: const Text(''),
      ),
      backgroundColor: const Color(0xffF3F3F3),
      body: Align(
        alignment: Alignment.center,
        child: Column(
          children: [
            Image.asset(
              'assets/images/logo.png',
              width: 120.0,
            ),
            const SizedBox(
              height: 40,
            ),
            Text(
              'Nouveau code secret',
              style: GoogleFonts.inter(
                  color: primary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.phoneNumber,
              style: GoogleFonts.inter(
                  fontSize: 16, fontWeight: FontWeight.w700),
            ),
            const SizedBox(
              height: 40,
            ),
            Pinput(
              obscureText: true,
              controller: PasswordController,
              defaultPinTheme: defaultPinPutTheme,
              focusedPinTheme: defaultPinPutTheme.copyWith(
                  decoration: defaultPinPutTheme.decoration!
                      .copyWith(border: Border.all(color: primary))),
              length: 4,
              onCompleted: (pin) async {
                try {
                  String password = pin;

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => confirmSecreCode(
                            phoneNumber: widget.phoneNumber,
                            uniqueKey: widget.uniqueKey,
                            Password: password,
                            initAction: widget.initAction)),
                  );
                } catch (e) {
                  print("Échec de l'envoi: $e");
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("OTP n'est pas envoyé. Veuillez réessayer."),
                    ),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
