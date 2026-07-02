import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:ujaa/features/tickets/screens/ticket_flow_page.dart';
import 'package:ujaa/models/response.model.dart';

import '../../core/services/auth.service.dart';
import '../../widget/colors.dart';

class confirmSecreCode extends StatefulWidget {
  final String phoneNumber;
  final String uniqueKey;
  final String Password;
  final String initAction;

  const confirmSecreCode(
      {super.key,
      required this.phoneNumber,
      required this.uniqueKey,
      required this.Password,
      required this.initAction});

  @override
  State<confirmSecreCode> createState() => _confirmSecreCodeState();
}

class _confirmSecreCodeState extends State<confirmSecreCode> {
  final ConfirmPasswordController = TextEditingController();
  final authService = AuthService();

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
              textAlign: TextAlign.center,
              'Confirmer le code secret',
              style: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700),
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              widget.phoneNumber,
              style: GoogleFonts.inter(
                  color: primary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(
              height: 40,
            ),
            Pinput(
              obscureText: true,
              controller: ConfirmPasswordController,
              defaultPinTheme: defaultPinPutTheme,
              focusedPinTheme: defaultPinPutTheme.copyWith(
                  decoration: defaultPinPutTheme.decoration!
                      .copyWith(border: Border.all(color: primary))),
              length: 4,
              onCompleted: (pin) async {
                try {
                  String confirmPassword = pin;

                  if (widget.Password.compareTo(confirmPassword) != 0) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Les deux codes pin ne sont pas conformes."),
                      ),
                    );
                    return;
                  }

                  Response response;
                  Map<String, dynamic> data = {
                    'key': widget.uniqueKey,
                    'password': widget.Password
                  };

                  if (widget.initAction.compareTo('INITIALIZATION') == 0) {
                    response = await authService.completRegister(data);
                  } else {
                    response = await authService.resetPassword(data);
                  }

                  if (response.status?.compareTo('OK') == 0) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                          builder: (context) => TicketFlowPage(
                                key: UniqueKey(),
                                initialStep: 0,
                              )),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(response.message.toString()),
                      ),
                    );
                  }
                } catch (e) {
                  print("Échec de l'envoi: $e");
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Les deux codes pin ne sont pas conformes."),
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
