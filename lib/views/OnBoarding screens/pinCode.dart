import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';
import 'package:ujaa/core/services/auth.service.dart';
import 'package:ujaa/features/tickets/screens/ticket_flow_page.dart';
import 'package:ujaa/widget/colors.dart';
import 'add_number.dart';

class PinCode extends StatefulWidget {
  final String phoneNumber;

  const PinCode({super.key, required this.phoneNumber});

  @override
  State<PinCode> createState() => _PinCodeState();
}

class _PinCodeState extends State<PinCode> {
  final PasswordController = TextEditingController();
  final authService = AuthService();
  bool _isLoading = false;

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
        automaticallyImplyLeading: false,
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
              'Code secret',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                  color: primary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(
              height: 20,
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
                setState(() {
                  _isLoading = true;
                });
                try {
                  String password = PasswordController.text;
                  Map<String, dynamic> data = {
                    'login': widget.phoneNumber,
                    'password': password
                  };

                  final response = await authService.authenticate(data);
                  if (response.status?.compareTo('OK') == 0) {
                    Navigator.of(context).pushReplacement(MaterialPageRoute(
                        builder: (context) => TicketFlowPage(
                              key: UniqueKey(),
                              initialStep: 0,
                            )));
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
                      content: Text(
                          "Une erreur s'est produite. Veuillez réessayer."),
                    ),
                  );
                } finally {
                  setState(() {
                    _isLoading = false;
                  });
                }
              },
            ),
            const SizedBox(
              height: 20,
            ),
            const SizedBox(
              height: 5,
            ),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : TextButton(
                    onPressed: () {
                      setState(() {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (context) =>
                                  const AddNumber(initAction: 'CHANGE')),
                        );
                      });
                    },
                    child: const Text('J\'ai oublié mon code'))
          ],
        ),
      ),
    );
  }
}
