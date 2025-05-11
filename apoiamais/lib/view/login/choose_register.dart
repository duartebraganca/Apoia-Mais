import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:apoiamais/view/login/volunteer_registration_page.dart';
//import 'charity/charity_register_page.dart';
//import 'package:apoiamais/view/login/volunteer_registration.dart';

class RegisterTypePage extends StatelessWidget {
  const RegisterTypePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F1E7),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    child: Text(
                      'Apoia causas.\nConecta corações.',
                      style: GoogleFonts.sumana(
                        fontSize: 40,
                        color: Color(0xFF601700),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    child: Text(
                      'Como queres ajudar?',
                      style: GoogleFonts.sumana(
                        fontSize: 20,
                        color: Color(0xFF6B6255),
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                  Column(
                    children: [
                      SizedBox(height: 16),
                      _buildVolunteerButton(context),
                      SizedBox(height: 10),
                      _buildCharityButton(context),
                    ],
                  ),
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 33.0),
                child: _buildRedLogo(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

Widget _buildCharityButton(BuildContext context) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    height: MediaQuery.of(context).size.height * 0.07,
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => RegisterTypePage()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF8F1E7),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: const BorderSide(color: Color(0xFFD9C9B4), width: 3),
        ),
      ),
      child: Text(
        'Como Organização!',
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: Color(0xFF7E4029),
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget _buildVolunteerButton(BuildContext context) {
  return SizedBox(
    width: MediaQuery.of(context).size.width * 0.8,
    height: MediaQuery.of(context).size.height * 0.07,
    child: ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => VolunteerRegistrationPage()),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFF8F1E7),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(50),
          side: const BorderSide(color: Color(0xFFD9C9B4), width: 3),
        ),
      ),
      child: Text(
        'Como Voluntario!',
        style: GoogleFonts.sumana(
          fontSize: 20,
          color: Color(0xFF002626),
          fontWeight: FontWeight.bold,
        ),
      ),
    ),
  );
}

Widget _buildRedLogo() {
  return RichText(
    text: TextSpan(
      children: [
        TextSpan(
          text: 'Apoia',
          style: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFFA76D60),
            fontWeight: FontWeight.w100,
          ),
        ),
        TextSpan(
          text: '+',
          style: GoogleFonts.sumana(
            fontSize: 20,
            color: const Color(0xFF601700),
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    ),
  );
}
//class RegisterTypePage extends StatelessWidget {
  //const RegisterTypePage({super.key});

  //@override
  //Widget build(BuildContext context) {
    //return Scaffold(
      //appBar: AppBar(title: const Text('Register As')),
      //body: Center(
        //child: Column(
          //mainAxisAlignment: MainAxisAlignment.center,
          //children: [
            //ElevatedButton(
              //child: const Text('Volunteer'),
              //onPressed:
                  //() => Navigator.push(
                    //context,
                    //MaterialPageRoute(builder: (context) => const EventsView()),
                  //),
            //),
            //const SizedBox(height: 20),
            //ElevatedButton(
              //onPressed:
                  //() => Navigator.push(
                    //context,
                    //MaterialPageRoute(builder: (context) => const EventsView()),
                  //),
              //child: const Text('Charity Organization'),
            //),
          //],
        //),
      //),
    //);
  //}
//}
