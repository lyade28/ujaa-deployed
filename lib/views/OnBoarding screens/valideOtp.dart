import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import '../../core/services/auth.service.dart';
import '../../widget/colors.dart';
import 'pinCode.dart';
import 'secret-code.dart';

class ValideOtp extends StatefulWidget {
  final String phoneNumber;
  final String initAction;

  const ValideOtp(
      {super.key, required this.phoneNumber, required this.initAction});

  @override
  State<ValideOtp> createState() => _ValideOtpState();
}

class _ValideOtpState extends State<ValideOtp> {
  final otpController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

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
        border: Border.all(color: Colors.grey),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3F3),
        automaticallyImplyLeading: false,
      ),
      backgroundColor: const Color(0xffF3F3F3),
      body: Container(
        margin: const EdgeInsets.all(16),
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
              'Entrer le code OTP envoyé sur votre numéro',
              style: GoogleFonts.inter(
                  color: primary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(
              height: 25,
            ),
            Container(
              child: Pinput(
                controller: otpController,
                defaultPinTheme: defaultPinPutTheme,
                focusedPinTheme: defaultPinPutTheme.copyWith(
                  decoration: defaultPinPutTheme.decoration!.copyWith(
                    border: Border.all(color: primary),
                  ),
                ),
                length: 6,
                onCompleted: (pin) async {
                  try {
                    String otp = pin;

                    if (otp.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Veuillez entrer le code OTP."),
                        ),
                      );
                      return;
                    }

                    Map<String, dynamic> OTP = {
                      'login': widget.phoneNumber,
                      'otpCode': int.parse(otp),
                    };

                    final response = await authService.validOtp(OTP);
                    if (response.status?.compareTo('OK') == 0) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(response.message.toString()),
                        ),
                      );

                      if (widget.initAction == 'INITIALIZATION') {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (context) => secreCode(
                                  phoneNumber: widget.phoneNumber,
                                  uniqueKey: response.payload,
                                  initAction: widget.initAction)),
                        );
                      } else {
                        Navigator.of(context).pushReplacement(
                          MaterialPageRoute(
                              builder: (context) =>
                                  PinCode(phoneNumber: widget.phoneNumber)),
                        );
                      }
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(response.message.toString()),
                        ),
                      );
                    }
                  } catch (e) {
                    print("Échec de la validation de l'OTP: $e");
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            "Une erreur s'est produite. Veuillez réessayer."),
                      ),
                    );
                  }
                },
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Vous n’avez rien reçu ?",
                  style: TextStyle(color: text, fontSize: 16),
                ),
                const SizedBox(
                  width: 5,
                ),
                GestureDetector(
                  onTap: () {},
                  child: TextButton(
                      child: const Text(
                        'Renvoyer le code',
                        style: TextStyle(
                          color: secondary,
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text("Resent OTP"),
                          ),
                        );
                      }),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
