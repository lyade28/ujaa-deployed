import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:ujaa/models/response.model.dart';

import 'valideOtp.dart';

import '../../core/services/auth.service.dart';
import '../../widget/colors.dart';

class AddNumber extends StatefulWidget {
  final String initAction;
  const AddNumber({super.key, required this.initAction});

  @override
  State<AddNumber> createState() => _AddNumberState();
}

class _AddNumberState extends State<AddNumber> {
  final phoneNumberController = TextEditingController();
  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final authService = AuthService();

    return Scaffold(
      backgroundColor: const Color(0xffF3F3F3),
      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3F3),
        elevation: 0,
        automaticallyImplyLeading: false,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Center(
              child: Text(
                'Changer de numéro',
                style: GoogleFonts.inter(
                  color: const Color.fromARGB(255, 216, 10, 10),
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Saisissez votre numéro',
              style: GoogleFonts.inter(
                  color: primary,
                  fontSize: 20,
                  fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 10),
            Text(
              'Veuillez entrer votre numéro de téléphone. Un code OTP vous sera envoyé pour vérification.',
              style: GoogleFonts.inter(fontSize: 14, color: Colors.grey[800]),
            ),
            const SizedBox(height: 25),
            Text(
              'Téléphone',
              style: GoogleFonts.inter(
                color: primary,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 8),
            IntlPhoneField(
              enabled: !_isLoading,
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white,
                hintText: "Ex: 77 123 45 67",
                contentPadding:
                    const EdgeInsets.symmetric(vertical: 18, horizontal: 12),
                enabledBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: Colors.grey),
                  borderRadius: BorderRadius.circular(10),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: const BorderSide(color: secondary),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              initialCountryCode: 'SN',
              onChanged: (phone) {
                setState(() {
                  phoneNumberController.text = phone.completeNumber;
                });
              },
            ),
            const Spacer(),
            Text(
              'En cliquant sur "Suivant", vous acceptez nos conditions générales et la politique de confidentialité.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(fontSize: 13, color: Colors.grey[700]),
            ),
            const SizedBox(height: 16),
            _isLoading
                ? const Center(child: CircularProgressIndicator())
                : SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0E2724),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () async {
                        setState(() {
                          _isLoading = true;
                        });

                        try {
                          final phoneNumber =
                              phoneNumberController.text.replaceAll("+", "");
                          if (phoneNumber.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    "Veuillez entrer un numéro de téléphone valide."),
                              ),
                            );
                            setState(() {
                              _isLoading = false;
                            });
                            return;
                          }

                          Response response = Response(status: '', message: '');
                          Map<String, dynamic> data = {'login': phoneNumber};

                          if (widget.initAction == 'INITIALIZATION') {
                            response = await authService.initRegister(data);
                          } else if (widget.initAction == 'CHANGE') {
                            response = await authService.forgetPassword(data);
                          }

                          if (response.status == 'CREATED' ||
                              response.status == 'OK') {
                            Navigator.of(context).pushReplacement(
                              MaterialPageRoute(
                                builder: (context) => ValideOtp(
                                  phoneNumber: phoneNumber,
                                  initAction: widget.initAction,
                                ),
                              ),
                            );
                          } else {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                  content: Text(response.message ?? 'Erreur')),
                            );
                          }
                        } catch (e) {
                          print("Erreur OTP : $e");
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  "OTP non envoyé. Veuillez réessayer plus tard."),
                            ),
                          );
                        } finally {
                          setState(() {
                            _isLoading = false;
                          });
                        }
                      },
                      child: Text(
                        'Suivant',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFBFEA9C),
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }
}
