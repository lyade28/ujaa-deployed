import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

import '../../widget/btn.dart';
import '../../widget/colors.dart';
import '../../widget/fields.dart';

class AddInfo extends StatefulWidget {
  const AddInfo({
    super.key,
  });

  @override
  State<AddInfo> createState() => _AddInfoState();
}

class _AddInfoState extends State<AddInfo> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xffF3F3F3),
      ),
      backgroundColor: const Color(0xffF3F3F3),
      body: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Informations',
                  style: GoogleFonts.inter(
                    fontSize: 25,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: double.infinity,
                  child: Text(
                    'Téléphone ',
                    style: GoogleFonts.inter(fontSize: 16, color: Colors.black),
                  ),
                ),
                IntlPhoneField(
                  decoration: const InputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(vertical: 16, horizontal: 10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: secondary),
                    ),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey),
                    ),
                    labelStyle: TextStyle(color: Colors.grey),
                    fillColor: Colors.white,
                    filled: true,
                  ),
                  initialCountryCode: 'SN',
                  onChanged: (phone) {
                    print(phone.completeNumber);
                  },
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: double.infinity,
                  child: Text(
                    'Prenom ',
                    style: GoogleFonts.inter(fontSize: 16, color: Colors.black),
                  ),
                ),
                fieds(),
                const SizedBox(
                  height: 10,
                ),
                Container(
                  margin: const EdgeInsets.symmetric(vertical: 5),
                  width: double.infinity,
                  child: Text(
                    'Nom ',
                    style: GoogleFonts.inter(fontSize: 16, color: Colors.black),
                  ),
                ),
                fieds(),
                const SizedBox(
                  height: 80,
                ),
                btn('Suivant', () {
                  setState(() {});
                })
              ],
            ),
          ),
        ),
      ),
    );
  }
}
